// Decompiled by fxopack.

struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
    float4 m_centerPosition;
};

struct PBRParams
{
    float mossDirectMult;
    float mossIndirectMult;
    float mossSheenFactor;
    float mossGrassSheenFactor;
    float3 mossAddColor;
    float mossAddColorTint;
    float mossIndirectBRDFFactor;
    float mossMinMaskMult;
    float mossMaxMaskMult;
    float snowDirectMult;
    float3 snowScatterColor;
    float snowScatterColorTint;
    float snowIndirectMultShittySS;
    float snowIndirectMultBase;
    float snowIndirectBRDFFactor;
    float snowMinMaskMult;
    float snowMaxMaskMult;
    int shadingModel;
    float padding0;
    float padding1;
};

struct AlbedoParams
{
    float4 baseColor;
    float4 params;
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
    float3 m_dir;
    float padding;
};

struct PSLightMult
{
    float m_PsDirLightMultDeferred;
    float m_PsIndirLightMultDeferred;
    float m_PsDirLightMultForward;
    float m_PsIndirLightMultForward;
    float m_PsIllumMultDeferred;
    float m_PsIllumMultForward;
    float m_PsRibbonMultDeferred;
    float m_PsRibbonMultForward;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 areaRadius;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
};

shared ubuffer PerFrame
{
    float g_volumetricEffectsMul : VolumetricEffectsMul;
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    FogParams g_fogParams : FogParams;
    PBRParams g_pbrParams : PBRParams;
    AlbedoParams g_albedoParams : AlbedoParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMSettings : PMREMSettings;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    PSLightMult g_PSLightMult : PSLightMult;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterUVSize : ClusterUVSize;
    bool g_enableEnvironmentDependentEmission : EnableEnvironmentDependentEmission;
    float g_lodLinearBias : LodLinearBias;
    float4 g_pyrometerParams : PyrometerParams;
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
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
    float4 g_viewPort : ViewPort;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float g_edgeDrawerData < bool exposedRuntime = true; >;
bool g_enableVAT < bool exposed = true; string groupName = "VATParam"; string name = "Enable VAT"; string control = "Checkbox"; > = true;
int g_timeMode < bool exposed = true; string groupName = "VATParam"; string name = "Time Mode"; string control = "ComboBox"; string values = "('Manual Oneshot', 0);
('Manual Cycled', 1);
('Loop', 2);
('Sequences', 3);"; >;
float g_AnimationDuration < bool exposed = true; string groupName = "VATParam"; string name = "Anim duration"; > = 10.0;
float g_AnimationTime < bool exposed = true; string groupName = "VATParam"; string name = "Anim time"; string control = "Slider"; float4 range = {0, 1, 0.001, 4}; > = 1.0;
float4 g_timeRandomizationParams < bool exposed = true; string groupName = "VATParam.Randomization"; string xName = "Enable Time Offset"; string xControl = "CheckBox"; string yName = "Offset Interval Start"; float4 yRange = {0, 1, 0.001, 4}; string zName = "Offset Interval End"; float4 zRange = {0, 1, 0.001, 4}; > = float4(0.0, 0.0, 1.0, 0.0);
float3 g_sequence_0 < bool exposed = true; string groupName = "Sequences"; string xyName = "0) Frame Range"; string zName = "0) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(0.0, 99.0, 0.0);
float g_cursor_0 < bool exposed = true; >;
float3 g_sequence_1 < bool exposed = true; string groupName = "Sequences"; string xyName = "1) Frame Range"; string zName = "1) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(100.0, 199.0, 0.0);
float g_cursor_1 < bool exposed = true; >;
float3 g_sequence_2 < bool exposed = true; string groupName = "Sequences"; string xyName = "2) Frame Range"; string zName = "2) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(200.0, 299.0, 0.0);
float g_cursor_2 < bool exposed = true; >;
float3 g_sequence_3 < bool exposed = true; string groupName = "Sequences"; string xyName = "3) Frame Range"; string zName = "3) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(300.0, 399.0, 0.0);
float g_cursor_3 < bool exposed = true; >;
float3 g_sequence_4 < bool exposed = true; string groupName = "Sequences"; string xyName = "4) Frame Range"; string zName = "4) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(400.0, 499.0, 0.0);
float g_cursor_4 < bool exposed = true; >;
float3 g_sequence_5 < bool exposed = true; string groupName = "Sequences"; string xyName = "5) Frame Range"; string zName = "5) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(500.0, 599.0, 0.0);
float g_cursor_5 < bool exposed = true; >;
float3 g_sequence_6 < bool exposed = true; string groupName = "Sequences"; string xyName = "6) Frame Range"; string zName = "6) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(600.0, 699.0, 0.0);
float g_cursor_6 < bool exposed = true; >;
float3 g_sequence_7 < bool exposed = true; string groupName = "Sequences"; string xyName = "7) Frame Range"; string zName = "7) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(700.0, 799.0, 0.0);
float g_cursor_7 < bool exposed = true; >;
float3 g_sequence_8 < bool exposed = true; string groupName = "Sequences"; string xyName = "8) Frame Range"; string zName = "8) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(800.0, 899.0, 0.0);
float g_cursor_8 < bool exposed = true; >;
float3 g_sequence_9 < bool exposed = true; string groupName = "Sequences"; string xyName = "9) Frame Range"; string zName = "9) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(900.0, 999.0, 0.0);
float g_cursor_9 < bool exposed = true; >;
float g_current_sequence < bool exposed = true; >;
float g_last_sequence < bool exposed = true; >;
float g_blendTime < bool exposed = true; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < bool exposed = true; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
bool g_enableTransmission < bool exposed = true; string name = "Use Transmission"; string groupName = "Material Settings.Params"; >;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3, 4];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Adress Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether dither test should be performed"; string groupName = "Dithering"; > = false : [true, false];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_blueNoiseMap : BlueNoiseMap;
shared Texture2D g_ditherMap : DitherMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;
Texture2D g_posTexture < bool exposed = true; string name = "Position texture"; string groupName = "VATParam"; string fileFilter = "*_POS_VAT.dds;"; >;
Texture2D g_rotTexture < bool exposed = true; string name = "Rotation texture"; string groupName = "VATParam"; string fileFilter = "*_ROT_VAT.dds;"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;

sampler albedoSmlSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

uint4 fxo_size_g_rotTexture_uint(uint level)
{
    uint fxo_width, fxo_height, fxo_levels;
    g_rotTexture.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return uint4(fxo_width, fxo_height, 0u, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 normal0 : NORMAL0;
    float3 tangent0 : TANGENT0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float value117;
    float3 value112, value113, value114, transformed, value115, value116;
    float4 value111;

    if (g_enableVAT)
    {
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
        float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
        float product = sum6 * (sum1 * sum5 - sum2 * sum4);
        float product1 = sum6 * (sum2 * sum3 - sum * sum5);
        float product2 = sum6 * (sum * sum4 - sum1 * sum3);
        bool condition = 0.5 < g_timeRandomizationParams.x;
        float value = frac(sin(dot((float(g_objectID) * 2.3283064e-10).xxx, float3(127.1, 311.7, 783.089)))
            * 43758.547);
        float sum7 = g_timeRandomizationParams.z - g_timeRandomizationParams.y;
        float2 sum8 = (condition ? value * (sum7 < 0.0 ? sum7 + 1.0 : sum7) * g_AnimationDuration
            + g_timeRandomizationParams.y : 0.0) + g_time.xy;
        uint4 rotTextureSize = fxo_size_g_rotTexture_uint(0u);
        bool condition1 = g_timeMode != 3;
        float3 value29;

        if (condition1)
        {
            bool condition2 = g_timeMode == 2;
            float value1 = condition2 ? frac(sum8.y / g_AnimationDuration) : g_AnimationTime;
            float value2 = float(rotTextureSize.y + 0xffffffffu);
            float2 value3 = float2(rotTextureSize.xy);
            float value4 = g_timeMode != 0 ? value1 : value2 * saturate(value1) / value3.y;
            float sum9 = value4 + 1.0 / (value2 + 1.0);
            float value5 = condition2 ? value2 * frac(value4) : value2 * saturate(value4);
            float value6 = condition2 ? value2 * frac(sum9) : value2 * saturate(sum9);
            int value7 = int(value3.x * input.texcoord1.x);
            int value8 = int(value5);

            value29 = lerp(g_posTexture.Load(int3(value7, value8, 0)).xyz,
                g_posTexture.Load(int3(value7, int(value6), 0)).xyz, frac(value5));
        }
        else
        {
            uint value9 = uint(min(max(g_current_sequence, 0.0), 9.0));
            uint value10 = uint(min(max(g_last_sequence, 0.0), 9.0));
            bool condition3 = value9 == 8u;
            bool condition4 = value9 == 7u;
            bool condition5 = value9 == 6u;
            bool condition6 = value9 == 5u;
            bool condition7 = value9 == 4u;
            bool condition8 = value9 == 3u;
            bool condition9 = value9 == 2u;
            bool condition10 = value9 == 1u;
            bool condition11 = value9 == 0u;
            float3 value11 = condition4 ? g_sequence_7 : condition3 ? g_sequence_8 : g_sequence_9;
            float3 value12 = condition11 ? g_sequence_0 : condition10 ? g_sequence_1 : condition9 ? g_sequence_2
                : condition8 ? g_sequence_3 : condition7 ? g_sequence_4 : condition6 ? g_sequence_5 : condition5
                ? g_sequence_6 : value11;
            float value13 = condition4 ? g_cursor_7 : condition3 ? g_cursor_8 : g_cursor_9;
            float value14 = condition11 ? g_cursor_0 : condition10 ? g_cursor_1 : condition9 ? g_cursor_2 : condition8
                ? g_cursor_3 : condition7 ? g_cursor_4 : condition6 ? g_cursor_5 : condition5 ? g_cursor_6 : value13;
            bool condition12 = value10 == 8u;
            bool condition13 = value10 == 7u;
            bool condition14 = value10 == 6u;
            bool condition15 = value10 == 5u;
            bool condition16 = value10 == 4u;
            bool condition17 = value10 == 3u;
            bool condition18 = value10 == 2u;
            bool condition19 = value10 == 1u;
            bool condition20 = value10 == 0u;
            float3 value15 = condition13 ? g_sequence_7 : condition12 ? g_sequence_8 : g_sequence_9;
            float3 value16 = condition20 ? g_sequence_0 : condition19 ? g_sequence_1 : condition18 ? g_sequence_2
                : condition17 ? g_sequence_3 : condition16 ? g_sequence_4 : condition15 ? g_sequence_5 : condition14
                ? g_sequence_6 : value15;
            float value17 = condition13 ? g_cursor_7 : condition12 ? g_cursor_8 : g_cursor_9;
            float value18 = condition20 ? g_cursor_0 : condition19 ? g_cursor_1 : condition18 ? g_cursor_2
                : condition17 ? g_cursor_3 : condition16 ? g_cursor_4 : condition15 ? g_cursor_5 : condition14
                ? g_cursor_6 : value17;
            float value19 = value16.z == 1.0 ? min(saturate(1.0 - value18), g_blendTime) : g_blendTime;

            if (value10 != value9 && value14 < value19)
            {
                float sum10 = value12.y - value12.x + 1.0;
                float sum11 = value16.y - value16.x + 1.0;
                float sum12 = value18 + value14 * sum10 / sum11;
                float sum13 = 1.0 - value14 / value19;
                bool condition21 = value12.z == 0.0;
                float sum14 = value14 + 1.0 / sum10;
                float value20 = condition21 ? lerp(value12.x, value12.y, frac(value14))
                    : lerp(value12.x, value12.y, saturate(value14));
                float value21 = condition21 ? lerp(value12.x, value12.y, frac(sum14))
                    : lerp(value12.x, value12.y, saturate(sum14));
                int value22 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value23 = int(value20);
                float3 blended = lerp(g_posTexture.Load(int3(value22, value23, 0)).xyz,
                    g_posTexture.Load(int3(value22, int(value21), 0)).xyz, frac(value20));
                bool condition22 = value16.z == 0.0;
                float sum15 = sum12 + 1.0 / sum11;
                float blended1 = lerp(value16.x, value16.y, frac(sum15));
                float blended2 = lerp(value16.x, value16.y, saturate(sum15));
                float value24 = condition22 ? lerp(value16.x, value16.y, frac(sum12))
                    : lerp(value16.x, value16.y, saturate(sum12));
                float4 posTextureSample = g_posTexture.Load(int3(value22, int(value24), 0));

                value29 = lerp(blended, lerp(posTextureSample.xyz,
                    g_posTexture.Load(int3(value22, int(condition22 ? blended1 : blended2), 0)).xyz, frac(value24)),
                    sum13);
            }
            else
            {
                bool condition23 = value12.z == 0.0;
                float sum16 = value14 + 1.0 / (value12.y - value12.x + 1.0);
                float value25 = condition23 ? lerp(value12.x, value12.y, frac(value14))
                    : lerp(value12.x, value12.y, saturate(value14));
                float value26 = condition23 ? lerp(value12.x, value12.y, frac(sum16))
                    : lerp(value12.x, value12.y, saturate(sum16));
                int value27 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value28 = int(value25);

                value29 = lerp(g_posTexture.Load(int3(value27, value28, 0)).xyz,
                    g_posTexture.Load(int3(value27, int(value26), 0)).xyz, frac(value25));
            }
        }

        float value103, value100, value101, value102;
        float3 value104;

        if (condition1)
        {
            bool condition24 = g_timeMode == 2;
            float value30 = condition24 ? frac(sum8.x / g_AnimationDuration) : g_AnimationTime;
            float value31 = float(rotTextureSize.y + 0xffffffffu);
            float2 value32 = float2(rotTextureSize.xy);
            float value33 = g_timeMode != 0 ? value30 : saturate(value30) * value31 / value32.y;
            float sum17 = value33 + 1.0 / (value31 + 1.0);
            float value34 = condition24 ? value31 * frac(value33) : value31 * saturate(value33);
            int value35 = int(value32.x * input.texcoord1.x);
            int value36 = int(value34);
            int value37 = int(condition24 ? value31 * frac(sum17) : value31 * saturate(sum17));
            float value38 = frac(value34);
            float4 rotTextureSample = g_rotTexture.Load(int3(value35, value36, 0));
            uint value39 = asuint(rotTextureSample.x) >> 30u;
            float sum18 = float(asuint(rotTextureSample.x) & 1023u) * 0.0013824176 - 0.7071066;
            float sum19 = float(asuint(rotTextureSample.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
            float sum20 = float(asuint(rotTextureSample.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
            float value40 = sqrt(1.0 - sum18 * sum18 - sum19 * sum19 - sum20 * sum20);

            if (value39 != 0u)
            {
                if (value39 != 1u)
                {
                    if (value39 != 2u)
                    {
                        float next = value40;

                        value40 = sum20;
                        sum20 = next;
                    }

                    float next1 = sum19;

                    sum19 = value40;
                    value40 = next1;
                }

                float next2 = value40;

                value40 = sum18;
                sum18 = next2;
            }

            float4 rotTextureSample1 = g_rotTexture.Load(int3(value35, value37, 0));
            uint value41 = asuint(rotTextureSample1.x) >> 30u;
            float sum21 = float(asuint(rotTextureSample1.x) & 1023u) * 0.0013824176 - 0.7071066;
            float sum22 = float(asuint(rotTextureSample1.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
            float sum23 = float(asuint(rotTextureSample1.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
            float value42 = sqrt(1.0 - sum21 * sum21 - sum22 * sum22 - sum23 * sum23);

            if (value41 != 0u)
            {
                if (value41 != 1u)
                {
                    if (value41 != 2u)
                    {
                        float next3 = value42;

                        value42 = sum23;
                        sum23 = next3;
                    }

                    float next4 = sum22;

                    sum22 = value42;
                    value42 = next4;
                }

                float next5 = value42;

                value42 = sum21;
                sum21 = next5;
            }

            float dotProduct = dot(float4(value40, sum18, sum19, sum20), float4(value42, sum21, sum22, sum23));
            float value43 = dotProduct >= 0.0 ? 1.0 : -1.0;
            float value44 = min(abs(dotProduct), 1.0);
            float sum24 = 1.0 - value38;
            bool condition25 = value44 < 1.0;
            float product3 = sqrt(1.0 - value44)
                * (((0.074261 - value44 * 0.0187293) * value44 - 0.2121144) * value44 + 1.5707288);
            float ratio = 1.0 / sqrt(1.0 - value44 * value44);
            float value45 = condition25 ? ratio * sin(product3 * sum24) : value38;
            float value46 = condition25 ? ratio * sin(product3 * value38) : sum24;

            value103 = value45 * sum20 + value43 * (sum23 * value46);
            value104 = lerp(g_posTexture.Load(int3(value35, value36, 0)).xyz,
                g_posTexture.Load(int3(value35, value37, 0)).xyz, value38);
            value100 = value45 * value40 + value43 * (value42 * value46);
            value101 = value45 * sum18 + value43 * (sum21 * value46);
            value102 = value45 * sum19 + value43 * (sum22 * value46);
        }
        else
        {
            uint value47 = uint(min(max(g_current_sequence, 0.0), 9.0));
            uint value48 = uint(min(max(g_last_sequence, 0.0), 9.0));
            bool condition26 = value47 == 8u;
            bool condition27 = value47 == 7u;
            bool condition28 = value47 == 6u;
            bool condition29 = value47 == 5u;
            bool condition30 = value47 == 4u;
            bool condition31 = value47 == 3u;
            bool condition32 = value47 == 2u;
            bool condition33 = value47 == 1u;
            bool condition34 = value47 == 0u;
            float3 value49 = condition27 ? g_sequence_7 : condition26 ? g_sequence_8 : g_sequence_9;
            float3 value50 = condition34 ? g_sequence_0 : condition33 ? g_sequence_1 : condition32 ? g_sequence_2
                : condition31 ? g_sequence_3 : condition30 ? g_sequence_4 : condition29 ? g_sequence_5 : condition28
                ? g_sequence_6 : value49;
            float value51 = condition27 ? g_cursor_7 : condition26 ? g_cursor_8 : g_cursor_9;
            float value52 = condition34 ? g_cursor_0 : condition33 ? g_cursor_1 : condition32 ? g_cursor_2
                : condition31 ? g_cursor_3 : condition30 ? g_cursor_4 : condition29 ? g_cursor_5 : condition28
                ? g_cursor_6 : value51;
            bool condition35 = value48 == 8u;
            bool condition36 = value48 == 7u;
            bool condition37 = value48 == 6u;
            bool condition38 = value48 == 5u;
            bool condition39 = value48 == 4u;
            bool condition40 = value48 == 3u;
            bool condition41 = value48 == 2u;
            bool condition42 = value48 == 1u;
            bool condition43 = value48 == 0u;
            float3 value53 = condition36 ? g_sequence_7 : condition35 ? g_sequence_8 : g_sequence_9;
            float3 value54 = condition43 ? g_sequence_0 : condition42 ? g_sequence_1 : condition41 ? g_sequence_2
                : condition40 ? g_sequence_3 : condition39 ? g_sequence_4 : condition38 ? g_sequence_5 : condition37
                ? g_sequence_6 : value53;
            float value55 = condition36 ? g_cursor_7 : condition35 ? g_cursor_8 : g_cursor_9;
            float value56 = condition43 ? g_cursor_0 : condition42 ? g_cursor_1 : condition41 ? g_cursor_2
                : condition40 ? g_cursor_3 : condition39 ? g_cursor_4 : condition38 ? g_cursor_5 : condition37
                ? g_cursor_6 : value55;
            float value57 = value54.z == 1.0 ? min(saturate(1.0 - value56), g_blendTime) : g_blendTime;

            if (value48 != value47 && value52 < value57)
            {
                float sum25 = value50.y - value50.x + 1.0;
                float sum26 = value54.y - value54.x + 1.0;
                float sum27 = value56 + value52 * sum25 / sum26;
                float sum28 = 1.0 - value52 / value57;
                bool condition44 = value50.z == 0.0;
                float sum29 = value52 + 1.0 / sum25;
                float value58 = condition44 ? lerp(value50.x, value50.y, frac(value52))
                    : lerp(value50.x, value50.y, saturate(value52));
                int value59 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value60 = int(value58);
                float4 posTextureSample1 = g_posTexture.Load(int3(value59, value60, 0));
                int value61 = int(condition44 ? lerp(value50.x, value50.y, frac(sum29))
                    : lerp(value50.x, value50.y, saturate(sum29)));
                float4 posTextureSample2 = g_posTexture.Load(int3(value59, value61, 0));
                float value62 = frac(value58);
                float4 rotTextureSample2 = g_rotTexture.Load(int3(value59, value60, 0));
                uint value63 = asuint(rotTextureSample2.x) >> 30u;
                float sum30 = float(asuint(rotTextureSample2.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum31 = float(asuint(rotTextureSample2.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum32 = float(asuint(rotTextureSample2.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value64 = sqrt(1.0 - sum30 * sum30 - sum31 * sum31 - sum32 * sum32);

                if (value63 != 0u)
                {
                    if (value63 != 1u)
                    {
                        if (value63 != 2u)
                        {
                            float next6 = value64;

                            value64 = sum32;
                            sum32 = next6;
                        }

                        float next7 = sum31;

                        sum31 = value64;
                        value64 = next7;
                    }

                    float next8 = value64;

                    value64 = sum30;
                    sum30 = next8;
                }

                float4 rotTextureSample3 = g_rotTexture.Load(int3(value59, value61, 0));
                uint value65 = asuint(rotTextureSample3.x) >> 30u;
                float sum33 = float(asuint(rotTextureSample3.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum34 = float(asuint(rotTextureSample3.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum35 = float(asuint(rotTextureSample3.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value66 = sqrt(1.0 - sum33 * sum33 - sum34 * sum34 - sum35 * sum35);

                if (value65 != 0u)
                {
                    if (value65 != 1u)
                    {
                        if (value65 != 2u)
                        {
                            float next9 = value66;

                            value66 = sum35;
                            sum35 = next9;
                        }

                        float next10 = sum34;

                        sum34 = value66;
                        value66 = next10;
                    }

                    float next11 = value66;

                    value66 = sum33;
                    sum33 = next11;
                }

                float dotProduct1 = dot(float4(value64, sum30, sum31, sum32), float4(value66, sum33, sum34, sum35));
                float value67 = dotProduct1 >= 0.0 ? 1.0 : -1.0;
                float value68 = min(abs(dotProduct1), 1.0);
                float sum36 = 1.0 - value62;
                bool condition45 = value68 < 1.0;
                float product4 = sqrt(1.0 - value68)
                    * (((0.074261 - value68 * 0.0187293) * value68 - 0.2121144) * value68 + 1.5707288);
                float ratio1 = 1.0 / sqrt(1.0 - value68 * value68);
                float value69 = condition45 ? ratio1 * sin(sum36 * product4) : value62;
                float value70 = condition45 ? ratio1 * sin(value62 * product4) : sum36;
                float sum37 = value69 * value64 + value67 * (value66 * value70);
                float sum38 = value69 * sum30 + value67 * (sum33 * value70);
                float sum39 = value69 * sum31 + value67 * (sum34 * value70);
                float sum40 = value69 * sum32 + value67 * (sum35 * value70);
                bool condition46 = value54.z == 0.0;
                float sum41 = sum27 + 1.0 / sum26;
                float value71 = condition46 ? lerp(value54.x, value54.y, frac(sum27))
                    : lerp(value54.x, value54.y, saturate(sum27));
                int value72 = int(value71);
                int value73 = int(condition46 ? lerp(value54.x, value54.y, frac(sum41))
                    : lerp(value54.x, value54.y, saturate(sum41)));
                float value74 = frac(value71);
                float4 rotTextureSample4 = g_rotTexture.Load(int3(value59, value72, 0));
                uint value75 = asuint(rotTextureSample4.x) >> 30u;
                float sum42 = float(asuint(rotTextureSample4.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum43 = float(asuint(rotTextureSample4.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum44 = float(asuint(rotTextureSample4.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value76 = sqrt(1.0 - sum42 * sum42 - sum43 * sum43 - sum44 * sum44);

                if (value75 != 0u)
                {
                    if (value75 != 1u)
                    {
                        if (value75 != 2u)
                        {
                            float next12 = value76;

                            value76 = sum44;
                            sum44 = next12;
                        }

                        float next13 = sum43;

                        sum43 = value76;
                        value76 = next13;
                    }

                    float next14 = value76;

                    value76 = sum42;
                    sum42 = next14;
                }

                float4 rotTextureSample5 = g_rotTexture.Load(int3(value59, value73, 0));
                uint value77 = asuint(rotTextureSample5.x) >> 30u;
                float sum45 = float(asuint(rotTextureSample5.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum46 = float(asuint(rotTextureSample5.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum47 = float(asuint(rotTextureSample5.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value78 = sqrt(1.0 - sum45 * sum45 - sum46 * sum46 - sum47 * sum47);

                if (value77 != 0u)
                {
                    if (value77 != 1u)
                    {
                        if (value77 != 2u)
                        {
                            float next15 = value78;

                            value78 = sum47;
                            sum47 = next15;
                        }

                        float next16 = sum46;

                        sum46 = value78;
                        value78 = next16;
                    }

                    float next17 = value78;

                    value78 = sum45;
                    sum45 = next17;
                }

                float dotProduct2 = dot(float4(value76, sum42, sum43, sum44), float4(value78, sum45, sum46, sum47));
                float value79 = dotProduct2 >= 0.0 ? 1.0 : -1.0;
                float value80 = min(abs(dotProduct2), 1.0);
                float sum48 = 1.0 - value74;
                bool condition47 = value80 < 1.0;
                float product5 = sqrt(1.0 - value80)
                    * (((0.074261 - value80 * 0.0187293) * value80 - 0.2121144) * value80 + 1.5707288);
                float ratio2 = 1.0 / sqrt(1.0 - value80 * value80);
                float value81 = condition47 ? ratio2 * sin(sum48 * product5) : value74;
                float value82 = condition47 ? ratio2 * sin(value74 * product5) : sum48;
                float sum49 = value81 * value76 + value79 * (value78 * value82);
                float sum50 = value81 * sum42 + value79 * (sum45 * value82);
                float sum51 = value81 * sum43 + value79 * (sum46 * value82);
                float sum52 = value81 * sum44 + value79 * (sum47 * value82);
                float dotProduct3 = dot(float4(sum37, sum38, sum39, sum40), float4(sum49, sum50, sum51, sum52));
                float value83 = dotProduct3 >= 0.0 ? 1.0 : -1.0;
                float value84 = min(abs(dotProduct3), 1.0);
                float sum53 = 1.0 - sum28;
                bool condition48 = value84 < 1.0;
                float product6 = sqrt(1.0 - value84)
                    * (((0.074261 - value84 * 0.0187293) * value84 - 0.2121144) * value84 + 1.5707288);
                float ratio3 = 1.0 / sqrt(1.0 - value84 * value84);
                float value85 = condition48 ? ratio3 * sin(product6 * sum53) : sum28;
                float value86 = condition48 ? ratio3 * sin(product6 * sum28) : sum53;

                value103 = value85 * sum40 + value83 * (sum52 * value86);
                value104 = lerp(lerp(posTextureSample1.xyz, posTextureSample2.xyz, value62),
                    lerp(g_posTexture.Load(int3(value59, value72, 0)).xyz,
                    g_posTexture.Load(int3(value59, value73, 0)).xyz, value74), sum28);
                value100 = value85 * sum37 + value83 * (sum49 * value86);
                value101 = value85 * sum38 + value83 * (sum50 * value86);
                value102 = value85 * sum39 + value83 * (sum51 * value86);
            }
            else
            {
                bool condition49 = value50.z == 0.0;
                float sum54 = value52 + 1.0 / (value50.y - value50.x + 1.0);
                float value87 = condition49 ? lerp(value50.x, value50.y, frac(value52))
                    : lerp(value50.x, value50.y, saturate(value52));
                int value88 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value89 = int(value87);
                int value90 = int(condition49 ? lerp(value50.x, value50.y, frac(sum54))
                    : lerp(value50.x, value50.y, saturate(sum54)));
                float value91 = frac(value87);
                float4 rotTextureSample6 = g_rotTexture.Load(int3(value88, value89, 0));
                uint value92 = asuint(rotTextureSample6.x) >> 30u;
                float sum55 = float(asuint(rotTextureSample6.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum56 = float(asuint(rotTextureSample6.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum57 = float(asuint(rotTextureSample6.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value93 = sqrt(1.0 - sum55 * sum55 - sum56 * sum56 - sum57 * sum57);

                if (value92 != 0u)
                {
                    if (value92 != 1u)
                    {
                        if (value92 != 2u)
                        {
                            float next18 = value93;

                            value93 = sum57;
                            sum57 = next18;
                        }

                        float next19 = sum56;

                        sum56 = value93;
                        value93 = next19;
                    }

                    float next20 = value93;

                    value93 = sum55;
                    sum55 = next20;
                }

                float4 rotTextureSample7 = g_rotTexture.Load(int3(value88, value90, 0));
                uint value94 = asuint(rotTextureSample7.x) >> 30u;
                float sum58 = float(asuint(rotTextureSample7.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum59 = float(asuint(rotTextureSample7.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum60 = float(asuint(rotTextureSample7.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value95 = sqrt(1.0 - sum58 * sum58 - sum59 * sum59 - sum60 * sum60);

                if (value94 != 0u)
                {
                    if (value94 != 1u)
                    {
                        if (value94 != 2u)
                        {
                            float next21 = value95;

                            value95 = sum60;
                            sum60 = next21;
                        }

                        float next22 = sum59;

                        sum59 = value95;
                        value95 = next22;
                    }

                    float next23 = value95;

                    value95 = sum58;
                    sum58 = next23;
                }

                float dotProduct4 = dot(float4(value93, sum55, sum56, sum57), float4(value95, sum58, sum59, sum60));
                float value96 = dotProduct4 >= 0.0 ? 1.0 : -1.0;
                float value97 = min(abs(dotProduct4), 1.0);
                float sum61 = 1.0 - value91;
                bool condition50 = value97 < 1.0;
                float product7 = sqrt(1.0 - value97)
                    * (((0.074261 - value97 * 0.0187293) * value97 - 0.2121144) * value97 + 1.5707288);
                float ratio4 = 1.0 / sqrt(1.0 - value97 * value97);
                float value98 = condition50 ? ratio4 * sin(product7 * sum61) : value91;
                float value99 = condition50 ? ratio4 * sin(product7 * value91) : sum61;

                value103 = value98 * sum57 + value96 * (sum60 * value99);
                value104 = lerp(g_posTexture.Load(int3(value88, value89, 0)).xyz,
                    g_posTexture.Load(int3(value88, value90, 0)).xyz, value91);
                value100 = value98 * value93 + value96 * (value95 * value99);
                value101 = value98 * sum55 + value96 * (sum58 * value99);
                value102 = value98 * sum56 + value96 * (sum59 * value99);
            }
        }

        float sum62 = value103 * sum1 + (value102 * sum - sum2 * value100);
        float sum63 = value103 * sum2 + (value100 * sum1 - sum * value101);
        float sum64 = value103 * sum + (value101 * sum2 - sum1 * value102);
        float product8 = value101 * sum64;
        float sum65 = value101 * sum63 - value102 * sum62;
        float sum66 = value102 * sum64 - value100 * sum63;
        float sum67 = value103 * sum4 + (value102 * sum3 - sum5 * value100);
        float sum68 = value103 * sum5 + (value100 * sum4 - sum3 * value101);
        float sum69 = value103 * sum3 + (value101 * sum5 - sum4 * value102);
        float product9 = value101 * sum69;
        float sum70 = value101 * sum68 - value102 * sum67;
        float sum71 = value102 * sum69 - value100 * sum68;
        float sum72 = value103 * product1 + (value102 * product - product2 * value100);
        float sum73 = value103 * product2 + (value100 * product1 - product * value101);
        float sum74 = value103 * product + (value101 * product2 - product1 * value102);
        float product10 = value101 * sum74;
        float sum75 = value101 * sum73 - value102 * sum72;
        float sum76 = value102 * sum74 - value100 * sum73;

        transformed = mul(float4(value104 * 0.01 + input.position0.xyz, 1.0), g_world).xyz;

        float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value105 = max(factor.yw, factor.xz);
        float value106 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value105.y, value105.x)
            * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) : 0.0;
        float3 sum77 = transformed - g_fogParams.m_centerPosition.xyz;
        float dotProduct5 = dot(sum77, sum77);
        float value107 = rsqrt(dotProduct5);
        float product11 = (0.001 < abs(sum77.y) ? sum77.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio5 = (1.0 - exp2(-product11)) * g_fogParamsView.x / product11;
        float blended3 = lerp(1.0
            - min(exp2(-(max(dotProduct5 * value107 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio5)),
            1.0), 1.0, value106);

        value111 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
        value112 = normalize(mul(normalize(float3(sum65 * 2.0 + sum, sum66 * 2.0 + sum1, (value100 * sum62 - product8)
            * 2.0 + sum2)), (float3x3)g_world));
        value113 = normalize(mul(normalize(float3(sum70 * 2.0 + sum3, sum71 * 2.0 + sum4, (value100 * sum67 - product9)
            * 2.0 + sum5)), (float3x3)g_world));
        value114 = normalize(mul(normalize(float3(sum75 * 2.0 + product, sum76 * 2.0 + product1,
            (value100 * sum72 - product10) * 2.0 + product2)), (float3x3)g_world));
        value115 = g_writeGBufferVelocityBranch
            ? mul(float4(mul(float4(value29 * 0.01 + input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0),
            g_reprojectionMat).xyw : 0.0;
        value116 = blended3 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
        value117 = 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y;
    }
    else
    {
        transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;

        float sum78 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum79 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum80 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum81 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
        float sum82 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum83 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum84 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
        float product12 = sum79 * sum83;
        float product13 = sum80 * sum81;
        float sum85 = sum80 * sum83 - sum78 * sum82;
        float4 factor1 = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value108 = max(factor1.yw, factor1.xz);
        float value109 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value108.y, value108.x) : 0.0;
        float3 sum86 = transformed - g_fogParams.m_centerPosition.xyz;
        float dotProduct6 = dot(sum86, sum86);
        float value110 = rsqrt(dotProduct6);
        float product14 = (0.001 < abs(sum86.y) ? sum86.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio6 = (1.0 - exp2(-product14)) * g_fogParamsView.x / product14;
        float blended4 = lerp(1.0
            - min(exp2(-(max(dotProduct6 * value110 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio6)),
            1.0), 1.0, value109);

        value111 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
        value112 = normalize(mul(float3(sum79, sum80, sum78), (float3x3)g_world));
        value113 = normalize(mul(float3(sum81, sum82, sum83), (float3x3)g_world));
        value114 = normalize(mul(float3(sum84 * sum85, sum84 * (sum78 * sum81 - product12), sum84
            * (sum79 * sum82 - product13)), (float3x3)g_world));
        value115 = g_writeGBufferVelocityBranch
            ? mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw : 0.0;
        value116 = blended4 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
        value117 = 1.0 - blended4 * g_fogParams.m_scatterStartEnabled.y;
    }

    output.sv_position0 = value111;
    output.normal0 = value112;
    output.tangent0 = value113;
    output.texcoord0 = value114;
    output.texcoord1 = float4(input.texcoord0, 0.0, 0.0);
    output.texcoord2 = transformed;
    output.texcoord3 = value115;
    output.texcoord4 = float4(value116, value117);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord1.xy);
    float2 sum = (g_useNormalPackDXT1 ? normalMapSample.xy : normalMapSample.wy) * 2.0 - 1.0;
    float2 value1 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord1.xy);
    float3 value2 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float sum1 = 1.0 - value2.x;
    float3 sum2 = sum.x * input.tangent0 + sum.y * input.texcoord0;
    float value3 = min(dot(sum, sum), 1.0);

    output.sv_target0 = float4(value2.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
        (applyOverlay ? value1.y : value1.x) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - value3) * ((input8 ? 1.0 : -1.0) * input.normal0) + sum2) * 0.5
        + 0.5, sum1);
    output.sv_target2 = float4(tex2D(albedoSmlSampler, input.texcoord1.xy).xyz, 0.0);

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord3.xy / input.texcoord3.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }

    output.sv_target3.zw = 0.0;

    if (DitherTestEnable)
    {
        uint2 value = uint2(input.sv_position0.xy);

        if (g_ditherCoeff * g_ditherMultiplier * 0.01 - g_ditherMap.Load(int3(int2(value & 7u), 0)).x - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x;
    int value1 = value + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value1);
    int3 value2 = value1 + int3(1, 2, 3);
    float4 instancingStreamSample1 = g_instancingStream.Load(value2.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value2.y);
    float4 instancingStreamSample3 = g_instancingStream.Load(value2.z);
    int value3 = value + ((g_instancingParams.z << 2) + g_instancingParams.y);
    float4 instancingStreamSample4 = g_instancingStream.Load(value3);
    int3 value4 = value3 + int3(1, 2, 3);
    float4 instancingStreamSample5 = g_instancingStream.Load(value4.x);
    float4 instancingStreamSample6 = g_instancingStream.Load(value4.y);
    float4 instancingStreamSample7 = g_instancingStream.Load(value4.z);
    float dotProduct5, dotProduct6, dotProduct7, value122;
    float3 value117, value118, value119, value120, value121;
    float4 value116;

    if (g_enableVAT)
    {
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
        float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
        float product = sum6 * (sum1 * sum5 - sum2 * sum4);
        float product1 = sum6 * (sum2 * sum3 - sum * sum5);
        float product2 = sum6 * (sum * sum4 - sum1 * sum3);
        bool condition = 0.5 < g_timeRandomizationParams.x;
        float value5 = frac(sin(dot((float(asuint(instancingStreamSample2.w)) * 2.3283064e-10).xxx,
            float3(127.1, 311.7, 783.089))) * 43758.547);
        float sum7 = g_timeRandomizationParams.z - g_timeRandomizationParams.y;
        float2 sum8 = (condition ? value5 * (sum7 < 0.0 ? sum7 + 1.0 : sum7) * g_AnimationDuration
            + g_timeRandomizationParams.y : 0.0) + g_time.xy;
        uint4 rotTextureSize = fxo_size_g_rotTexture_uint(0u);
        bool condition1 = g_timeMode != 3;
        float3 value34;

        if (condition1)
        {
            bool condition2 = g_timeMode == 2;
            float value6 = condition2 ? frac(sum8.y / g_AnimationDuration) : g_AnimationTime;
            float value7 = float(rotTextureSize.y + 0xffffffffu);
            float2 value8 = float2(rotTextureSize.xy);
            float value9 = g_timeMode != 0 ? value6 : saturate(value6) * value7 / value8.y;
            float sum9 = value9 + 1.0 / (value7 + 1.0);
            float value10 = condition2 ? value7 * frac(value9) : value7 * saturate(value9);
            float value11 = condition2 ? value7 * frac(sum9) : value7 * saturate(sum9);
            int value12 = int(value8.x * input.texcoord1.x);
            int value13 = int(value10);

            value34 = lerp(g_posTexture.Load(int3(value12, value13, 0)).xyz,
                g_posTexture.Load(int3(value12, int(value11), 0)).xyz, frac(value10));
        }
        else
        {
            uint value14 = uint(min(max(g_current_sequence, 0.0), 9.0));
            uint value15 = uint(min(max(g_last_sequence, 0.0), 9.0));
            bool condition3 = value14 == 8u;
            bool condition4 = value14 == 7u;
            bool condition5 = value14 == 6u;
            bool condition6 = value14 == 5u;
            bool condition7 = value14 == 4u;
            bool condition8 = value14 == 3u;
            bool condition9 = value14 == 2u;
            bool condition10 = value14 == 1u;
            bool condition11 = value14 == 0u;
            float3 value16 = condition4 ? g_sequence_7 : condition3 ? g_sequence_8 : g_sequence_9;
            float3 value17 = condition11 ? g_sequence_0 : condition10 ? g_sequence_1 : condition9 ? g_sequence_2
                : condition8 ? g_sequence_3 : condition7 ? g_sequence_4 : condition6 ? g_sequence_5 : condition5
                ? g_sequence_6 : value16;
            float value18 = condition4 ? g_cursor_7 : condition3 ? g_cursor_8 : g_cursor_9;
            float value19 = condition11 ? g_cursor_0 : condition10 ? g_cursor_1 : condition9 ? g_cursor_2 : condition8
                ? g_cursor_3 : condition7 ? g_cursor_4 : condition6 ? g_cursor_5 : condition5 ? g_cursor_6 : value18;
            bool condition12 = value15 == 8u;
            bool condition13 = value15 == 7u;
            bool condition14 = value15 == 6u;
            bool condition15 = value15 == 5u;
            bool condition16 = value15 == 4u;
            bool condition17 = value15 == 3u;
            bool condition18 = value15 == 2u;
            bool condition19 = value15 == 1u;
            bool condition20 = value15 == 0u;
            float3 value20 = condition13 ? g_sequence_7 : condition12 ? g_sequence_8 : g_sequence_9;
            float3 value21 = condition20 ? g_sequence_0 : condition19 ? g_sequence_1 : condition18 ? g_sequence_2
                : condition17 ? g_sequence_3 : condition16 ? g_sequence_4 : condition15 ? g_sequence_5 : condition14
                ? g_sequence_6 : value20;
            float value22 = condition13 ? g_cursor_7 : condition12 ? g_cursor_8 : g_cursor_9;
            float value23 = condition20 ? g_cursor_0 : condition19 ? g_cursor_1 : condition18 ? g_cursor_2
                : condition17 ? g_cursor_3 : condition16 ? g_cursor_4 : condition15 ? g_cursor_5 : condition14
                ? g_cursor_6 : value22;
            float value24 = value21.z == 1.0 ? min(saturate(1.0 - value23), g_blendTime) : g_blendTime;

            if (value19 < value24 && value15 != value14)
            {
                float sum10 = value17.y - value17.x + 1.0;
                float sum11 = value21.y - value21.x + 1.0;
                float sum12 = value23 + value19 * sum10 / sum11;
                float sum13 = 1.0 - value19 / value24;
                bool condition21 = value17.z == 0.0;
                float sum14 = value19 + 1.0 / sum10;
                float value25 = condition21 ? lerp(value17.x, value17.y, frac(value19))
                    : lerp(value17.x, value17.y, saturate(value19));
                float value26 = condition21 ? lerp(value17.x, value17.y, frac(sum14))
                    : lerp(value17.x, value17.y, saturate(sum14));
                int value27 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value28 = int(value25);
                float3 blended = lerp(g_posTexture.Load(int3(value27, value28, 0)).xyz,
                    g_posTexture.Load(int3(value27, int(value26), 0)).xyz, frac(value25));
                bool condition22 = value21.z == 0.0;
                float sum15 = sum12 + 1.0 / sum11;
                float blended1 = lerp(value21.x, value21.y, frac(sum15));
                float blended2 = lerp(value21.x, value21.y, saturate(sum15));
                float value29 = condition22 ? lerp(value21.x, value21.y, frac(sum12))
                    : lerp(value21.x, value21.y, saturate(sum12));
                float4 posTextureSample = g_posTexture.Load(int3(value27, int(value29), 0));

                value34 = lerp(blended, lerp(posTextureSample.xyz,
                    g_posTexture.Load(int3(value27, int(condition22 ? blended1 : blended2), 0)).xyz, frac(value29)),
                    sum13);
            }
            else
            {
                bool condition23 = value17.z == 0.0;
                float sum16 = value19 + 1.0 / (value17.y - value17.x + 1.0);
                float value30 = condition23 ? lerp(value17.x, value17.y, frac(value19))
                    : lerp(value17.x, value17.y, saturate(value19));
                float value31 = condition23 ? lerp(value17.x, value17.y, frac(sum16))
                    : lerp(value17.x, value17.y, saturate(sum16));
                int value32 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value33 = int(value30);

                value34 = lerp(g_posTexture.Load(int3(value32, value33, 0)).xyz,
                    g_posTexture.Load(int3(value32, int(value31), 0)).xyz, frac(value30));
            }
        }

        float3 sum17 = value34 * 0.01 + input.position0.xyz;
        float value105, value106, value107, value108;
        float3 value109;

        if (condition1)
        {
            bool condition24 = g_timeMode == 2;
            float value35 = condition24 ? frac(sum8.x / g_AnimationDuration) : g_AnimationTime;
            float value36 = float(rotTextureSize.y + 0xffffffffu);
            float2 value37 = float2(rotTextureSize.xy);
            float value38 = g_timeMode != 0 ? value35 : saturate(value35) * value36 / value37.y;
            float sum18 = value38 + 1.0 / (value36 + 1.0);
            float value39 = condition24 ? value36 * frac(value38) : value36 * saturate(value38);
            int value40 = int(value37.x * input.texcoord1.x);
            int value41 = int(value39);
            int value42 = int(condition24 ? value36 * frac(sum18) : value36 * saturate(sum18));
            float value43 = frac(value39);
            float4 rotTextureSample = g_rotTexture.Load(int3(value40, value41, 0));
            uint value44 = asuint(rotTextureSample.x) >> 30u;
            float sum19 = float(asuint(rotTextureSample.x) & 1023u) * 0.0013824176 - 0.7071066;
            float sum20 = float(asuint(rotTextureSample.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
            float sum21 = float(asuint(rotTextureSample.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
            float value45 = sqrt(1.0 - sum19 * sum19 - sum20 * sum20 - sum21 * sum21);

            if (value44 != 0u)
            {
                if (value44 != 1u)
                {
                    if (value44 != 2u)
                    {
                        float next = value45;

                        value45 = sum21;
                        sum21 = next;
                    }

                    float next1 = sum20;

                    sum20 = value45;
                    value45 = next1;
                }

                float next2 = value45;

                value45 = sum19;
                sum19 = next2;
            }

            float4 rotTextureSample1 = g_rotTexture.Load(int3(value40, value42, 0));
            uint value46 = asuint(rotTextureSample1.x) >> 30u;
            float sum22 = float(asuint(rotTextureSample1.x) & 1023u) * 0.0013824176 - 0.7071066;
            float sum23 = float(asuint(rotTextureSample1.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
            float sum24 = float(asuint(rotTextureSample1.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
            float value47 = sqrt(1.0 - sum22 * sum22 - sum23 * sum23 - sum24 * sum24);

            if (value46 != 0u)
            {
                if (value46 != 1u)
                {
                    if (value46 != 2u)
                    {
                        float next3 = value47;

                        value47 = sum24;
                        sum24 = next3;
                    }

                    float next4 = sum23;

                    sum23 = value47;
                    value47 = next4;
                }

                float next5 = value47;

                value47 = sum22;
                sum22 = next5;
            }

            float dotProduct = dot(float4(value45, sum19, sum20, sum21), float4(value47, sum22, sum23, sum24));
            float value48 = dotProduct >= 0.0 ? 1.0 : -1.0;
            float value49 = min(abs(dotProduct), 1.0);
            float sum25 = 1.0 - value43;
            bool condition25 = value49 < 1.0;
            float product3 = sqrt(1.0 - value49)
                * (((0.074261 - value49 * 0.0187293) * value49 - 0.2121144) * value49 + 1.5707288);
            float ratio = 1.0 / sqrt(1.0 - value49 * value49);
            float value50 = condition25 ? ratio * sin(product3 * sum25) : value43;
            float value51 = condition25 ? ratio * sin(product3 * value43) : sum25;

            value105 = value50 * value45 + value48 * (value47 * value51);
            value109 = lerp(g_posTexture.Load(int3(value40, value41, 0)).xyz,
                g_posTexture.Load(int3(value40, value42, 0)).xyz, value43);
            value106 = value50 * sum19 + value48 * (sum22 * value51);
            value107 = value50 * sum20 + value48 * (sum23 * value51);
            value108 = value50 * sum21 + value48 * (sum24 * value51);
        }
        else
        {
            uint value52 = uint(min(max(g_current_sequence, 0.0), 9.0));
            uint value53 = uint(min(max(g_last_sequence, 0.0), 9.0));
            bool condition26 = value52 == 8u;
            bool condition27 = value52 == 7u;
            bool condition28 = value52 == 6u;
            bool condition29 = value52 == 5u;
            bool condition30 = value52 == 4u;
            bool condition31 = value52 == 3u;
            bool condition32 = value52 == 2u;
            bool condition33 = value52 == 1u;
            bool condition34 = value52 == 0u;
            float3 value54 = condition27 ? g_sequence_7 : condition26 ? g_sequence_8 : g_sequence_9;
            float3 value55 = condition34 ? g_sequence_0 : condition33 ? g_sequence_1 : condition32 ? g_sequence_2
                : condition31 ? g_sequence_3 : condition30 ? g_sequence_4 : condition29 ? g_sequence_5 : condition28
                ? g_sequence_6 : value54;
            float value56 = condition27 ? g_cursor_7 : condition26 ? g_cursor_8 : g_cursor_9;
            float value57 = condition34 ? g_cursor_0 : condition33 ? g_cursor_1 : condition32 ? g_cursor_2
                : condition31 ? g_cursor_3 : condition30 ? g_cursor_4 : condition29 ? g_cursor_5 : condition28
                ? g_cursor_6 : value56;
            bool condition35 = value53 == 8u;
            bool condition36 = value53 == 7u;
            bool condition37 = value53 == 6u;
            bool condition38 = value53 == 5u;
            bool condition39 = value53 == 4u;
            bool condition40 = value53 == 3u;
            bool condition41 = value53 == 2u;
            bool condition42 = value53 == 1u;
            bool condition43 = value53 == 0u;
            float3 value58 = condition36 ? g_sequence_7 : condition35 ? g_sequence_8 : g_sequence_9;
            float3 value59 = condition43 ? g_sequence_0 : condition42 ? g_sequence_1 : condition41 ? g_sequence_2
                : condition40 ? g_sequence_3 : condition39 ? g_sequence_4 : condition38 ? g_sequence_5 : condition37
                ? g_sequence_6 : value58;
            float value60 = condition36 ? g_cursor_7 : condition35 ? g_cursor_8 : g_cursor_9;
            float value61 = condition43 ? g_cursor_0 : condition42 ? g_cursor_1 : condition41 ? g_cursor_2
                : condition40 ? g_cursor_3 : condition39 ? g_cursor_4 : condition38 ? g_cursor_5 : condition37
                ? g_cursor_6 : value60;
            float value62 = value59.z == 1.0 ? min(saturate(1.0 - value61), g_blendTime) : g_blendTime;

            if (value57 < value62 && value53 != value52)
            {
                float sum26 = value55.y - value55.x + 1.0;
                float sum27 = value59.y - value59.x + 1.0;
                float sum28 = value61 + value57 * sum26 / sum27;
                float sum29 = 1.0 - value57 / value62;
                bool condition44 = value55.z == 0.0;
                float sum30 = value57 + 1.0 / sum26;
                float value63 = condition44 ? lerp(value55.x, value55.y, frac(value57))
                    : lerp(value55.x, value55.y, saturate(value57));
                int value64 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value65 = int(value63);
                float4 posTextureSample1 = g_posTexture.Load(int3(value64, value65, 0));
                int value66 = int(condition44 ? lerp(value55.x, value55.y, frac(sum30))
                    : lerp(value55.x, value55.y, saturate(sum30)));
                float4 posTextureSample2 = g_posTexture.Load(int3(value64, value66, 0));
                float value67 = frac(value63);
                float4 rotTextureSample2 = g_rotTexture.Load(int3(value64, value65, 0));
                uint value68 = asuint(rotTextureSample2.x) >> 30u;
                float sum31 = float(asuint(rotTextureSample2.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum32 = float(asuint(rotTextureSample2.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum33 = float(asuint(rotTextureSample2.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value69 = sqrt(1.0 - sum31 * sum31 - sum32 * sum32 - sum33 * sum33);

                if (value68 != 0u)
                {
                    if (value68 != 1u)
                    {
                        if (value68 != 2u)
                        {
                            float next6 = value69;

                            value69 = sum33;
                            sum33 = next6;
                        }

                        float next7 = sum32;

                        sum32 = value69;
                        value69 = next7;
                    }

                    float next8 = value69;

                    value69 = sum31;
                    sum31 = next8;
                }

                float4 rotTextureSample3 = g_rotTexture.Load(int3(value64, value66, 0));
                uint value70 = asuint(rotTextureSample3.x) >> 30u;
                float sum34 = float(asuint(rotTextureSample3.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum35 = float(asuint(rotTextureSample3.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum36 = float(asuint(rotTextureSample3.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value71 = sqrt(1.0 - sum34 * sum34 - sum35 * sum35 - sum36 * sum36);

                if (value70 != 0u)
                {
                    if (value70 != 1u)
                    {
                        if (value70 != 2u)
                        {
                            float next9 = value71;

                            value71 = sum36;
                            sum36 = next9;
                        }

                        float next10 = sum35;

                        sum35 = value71;
                        value71 = next10;
                    }

                    float next11 = value71;

                    value71 = sum34;
                    sum34 = next11;
                }

                float dotProduct1 = dot(float4(value69, sum31, sum32, sum33), float4(value71, sum34, sum35, sum36));
                float value72 = dotProduct1 >= 0.0 ? 1.0 : -1.0;
                float value73 = min(abs(dotProduct1), 1.0);
                float sum37 = 1.0 - value67;
                bool condition45 = value73 < 1.0;
                float product4 = sqrt(1.0 - value73)
                    * (((0.074261 - value73 * 0.0187293) * value73 - 0.2121144) * value73 + 1.5707288);
                float ratio1 = 1.0 / sqrt(1.0 - value73 * value73);
                float value74 = condition45 ? ratio1 * sin(product4 * sum37) : value67;
                float value75 = condition45 ? ratio1 * sin(product4 * value67) : sum37;
                float sum38 = value74 * value69 + value72 * (value71 * value75);
                float sum39 = value74 * sum31 + value72 * (sum34 * value75);
                float sum40 = value74 * sum32 + value72 * (sum35 * value75);
                float sum41 = value74 * sum33 + value72 * (sum36 * value75);
                bool condition46 = value59.z == 0.0;
                float sum42 = sum28 + 1.0 / sum27;
                float value76 = condition46 ? lerp(value59.x, value59.y, frac(sum28))
                    : lerp(value59.x, value59.y, saturate(sum28));
                int value77 = int(value76);
                int value78 = int(condition46 ? lerp(value59.x, value59.y, frac(sum42))
                    : lerp(value59.x, value59.y, saturate(sum42)));
                float value79 = frac(value76);
                float4 rotTextureSample4 = g_rotTexture.Load(int3(value64, value77, 0));
                uint value80 = asuint(rotTextureSample4.x) >> 30u;
                float sum43 = float(asuint(rotTextureSample4.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum44 = float(asuint(rotTextureSample4.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum45 = float(asuint(rotTextureSample4.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value81 = sqrt(1.0 - sum43 * sum43 - sum44 * sum44 - sum45 * sum45);

                if (value80 != 0u)
                {
                    if (value80 != 1u)
                    {
                        if (value80 != 2u)
                        {
                            float next12 = value81;

                            value81 = sum45;
                            sum45 = next12;
                        }

                        float next13 = sum44;

                        sum44 = value81;
                        value81 = next13;
                    }

                    float next14 = value81;

                    value81 = sum43;
                    sum43 = next14;
                }

                float4 rotTextureSample5 = g_rotTexture.Load(int3(value64, value78, 0));
                uint value82 = asuint(rotTextureSample5.x) >> 30u;
                float sum46 = float(asuint(rotTextureSample5.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum47 = float(asuint(rotTextureSample5.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum48 = float(asuint(rotTextureSample5.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value83 = sqrt(1.0 - sum46 * sum46 - sum47 * sum47 - sum48 * sum48);

                if (value82 != 0u)
                {
                    if (value82 != 1u)
                    {
                        if (value82 != 2u)
                        {
                            float next15 = value83;

                            value83 = sum48;
                            sum48 = next15;
                        }

                        float next16 = sum47;

                        sum47 = value83;
                        value83 = next16;
                    }

                    float next17 = value83;

                    value83 = sum46;
                    sum46 = next17;
                }

                float dotProduct2 = dot(float4(value81, sum43, sum44, sum45), float4(value83, sum46, sum47, sum48));
                float value84 = dotProduct2 >= 0.0 ? 1.0 : -1.0;
                float value85 = min(abs(dotProduct2), 1.0);
                float sum49 = 1.0 - value79;
                bool condition47 = value85 < 1.0;
                float product5 = sqrt(1.0 - value85)
                    * (((0.074261 - value85 * 0.0187293) * value85 - 0.2121144) * value85 + 1.5707288);
                float ratio2 = 1.0 / sqrt(1.0 - value85 * value85);
                float value86 = condition47 ? ratio2 * sin(product5 * sum49) : value79;
                float value87 = condition47 ? ratio2 * sin(product5 * value79) : sum49;
                float sum50 = value86 * value81 + value84 * (value83 * value87);
                float sum51 = value86 * sum43 + value84 * (sum46 * value87);
                float sum52 = value86 * sum44 + value84 * (sum47 * value87);
                float sum53 = value86 * sum45 + value84 * (sum48 * value87);
                float dotProduct3 = dot(float4(sum38, sum39, sum40, sum41), float4(sum50, sum51, sum52, sum53));
                float value88 = dotProduct3 >= 0.0 ? 1.0 : -1.0;
                float value89 = min(abs(dotProduct3), 1.0);
                float sum54 = 1.0 - sum29;
                bool condition48 = value89 < 1.0;
                float product6 = sqrt(1.0 - value89)
                    * (((0.074261 - value89 * 0.0187293) * value89 - 0.2121144) * value89 + 1.5707288);
                float ratio3 = 1.0 / sqrt(1.0 - value89 * value89);
                float value90 = condition48 ? ratio3 * sin(product6 * sum54) : sum29;
                float value91 = condition48 ? ratio3 * sin(product6 * sum29) : sum54;

                value105 = value90 * sum38 + value88 * (sum50 * value91);
                value109 = lerp(lerp(posTextureSample1.xyz, posTextureSample2.xyz, value67),
                    lerp(g_posTexture.Load(int3(value64, value77, 0)).xyz,
                    g_posTexture.Load(int3(value64, value78, 0)).xyz, value79), sum29);
                value106 = value90 * sum39 + value88 * (sum51 * value91);
                value107 = value90 * sum40 + value88 * (sum52 * value91);
                value108 = value90 * sum41 + value88 * (sum53 * value91);
            }
            else
            {
                bool condition49 = value55.z == 0.0;
                float sum55 = value57 + 1.0 / (value55.y - value55.x + 1.0);
                float value92 = condition49 ? lerp(value55.x, value55.y, frac(value57))
                    : lerp(value55.x, value55.y, saturate(value57));
                int value93 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value94 = int(value92);
                int value95 = int(condition49 ? lerp(value55.x, value55.y, frac(sum55))
                    : lerp(value55.x, value55.y, saturate(sum55)));
                float value96 = frac(value92);
                float4 rotTextureSample6 = g_rotTexture.Load(int3(value93, value94, 0));
                uint value97 = asuint(rotTextureSample6.x) >> 30u;
                float sum56 = float(asuint(rotTextureSample6.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum57 = float(asuint(rotTextureSample6.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum58 = float(asuint(rotTextureSample6.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value98 = sqrt(1.0 - sum56 * sum56 - sum57 * sum57 - sum58 * sum58);

                if (value97 != 0u)
                {
                    if (value97 != 1u)
                    {
                        if (value97 != 2u)
                        {
                            float next18 = value98;

                            value98 = sum58;
                            sum58 = next18;
                        }

                        float next19 = sum57;

                        sum57 = value98;
                        value98 = next19;
                    }

                    float next20 = value98;

                    value98 = sum56;
                    sum56 = next20;
                }

                float4 rotTextureSample7 = g_rotTexture.Load(int3(value93, value95, 0));
                uint value99 = asuint(rotTextureSample7.x) >> 30u;
                float sum59 = float(asuint(rotTextureSample7.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum60 = float(asuint(rotTextureSample7.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum61 = float(asuint(rotTextureSample7.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value100 = sqrt(1.0 - sum59 * sum59 - sum60 * sum60 - sum61 * sum61);

                if (value99 != 0u)
                {
                    if (value99 != 1u)
                    {
                        if (value99 != 2u)
                        {
                            float next21 = value100;

                            value100 = sum61;
                            sum61 = next21;
                        }

                        float next22 = sum60;

                        sum60 = value100;
                        value100 = next22;
                    }

                    float next23 = value100;

                    value100 = sum59;
                    sum59 = next23;
                }

                float dotProduct4 = dot(float4(value98, sum56, sum57, sum58), float4(value100, sum59, sum60, sum61));
                float value101 = dotProduct4 >= 0.0 ? 1.0 : -1.0;
                float value102 = min(abs(dotProduct4), 1.0);
                float sum62 = 1.0 - value96;
                bool condition50 = value102 < 1.0;
                float product7 = sqrt(1.0 - value102)
                    * (((0.074261 - value102 * 0.0187293) * value102 - 0.2121144) * value102 + 1.5707288);
                float ratio4 = 1.0 / sqrt(1.0 - value102 * value102);
                float value103 = condition50 ? ratio4 * sin(product7 * sum62) : value96;
                float value104 = condition50 ? ratio4 * sin(product7 * value96) : sum62;

                value105 = value103 * value98 + value101 * (value100 * value104);
                value109 = lerp(g_posTexture.Load(int3(value93, value94, 0)).xyz,
                    g_posTexture.Load(int3(value93, value95, 0)).xyz, value96);
                value106 = value103 * sum56 + value101 * (sum59 * value104);
                value107 = value103 * sum57 + value101 * (sum60 * value104);
                value108 = value103 * sum58 + value101 * (sum61 * value104);
            }
        }

        float3 sum63 = value109 * 0.01 + input.position0.xyz;
        float sum64 = value108 * sum1 + (value107 * sum - sum2 * value105);
        float sum65 = value108 * sum2 + (value105 * sum1 - sum * value106);
        float sum66 = value108 * sum + (value106 * sum2 - sum1 * value107);
        float product8 = value107 * sum64;
        float product9 = value105 * sum65;
        float product10 = value106 * sum66;
        float3 direction = normalize(float3((value106 * sum65 - product8) * 2.0 + sum, (value107 * sum66 - product9)
            * 2.0 + sum1, (value105 * sum64 - product10) * 2.0 + sum2));
        float sum67 = value108 * sum4 + (value107 * sum3 - sum5 * value105);
        float sum68 = value108 * sum5 + (value105 * sum4 - sum3 * value106);
        float sum69 = value108 * sum3 + (value106 * sum5 - sum4 * value107);
        float product11 = value107 * sum67;
        float product12 = value105 * sum68;
        float product13 = value106 * sum69;
        float3 direction1 = normalize(float3((value106 * sum68 - product11) * 2.0 + sum3,
            (value107 * sum69 - product12) * 2.0 + sum4, (value105 * sum67 - product13) * 2.0 + sum5));
        float sum70 = value108 * product1 + (value107 * product - product2 * value105);
        float sum71 = value108 * product2 + (value105 * product1 - product * value106);
        float sum72 = value108 * product + (value106 * product2 - product1 * value107);
        float product14 = value107 * sum70;
        float product15 = value105 * sum71;
        float product16 = value106 * sum72;
        float3 direction2 = normalize(float3((value106 * sum71 - product14) * 2.0 + product,
            (value107 * sum72 - product15) * 2.0 + product1, (value105 * sum70 - product16) * 2.0 + product2));

        dotProduct5 = dot(float4(sum63, 1.0),
            float4(instancingStreamSample.x, instancingStreamSample1.x, instancingStreamSample2.x,
            instancingStreamSample3.x));
        dotProduct6 = dot(float4(sum63, 1.0),
            float4(instancingStreamSample.y, instancingStreamSample1.y, instancingStreamSample2.y,
            instancingStreamSample3.y));
        dotProduct7 = dot(float4(sum63, 1.0),
            float4(instancingStreamSample.z, instancingStreamSample1.z, instancingStreamSample2.z,
            instancingStreamSample3.z));

        float2 value110 = max(saturate((dotProduct7 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
            saturate((dotProduct5 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
        float value111 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value110.y, value110.x)
            * saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct6 * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) : 0.0;
        float sum73 = dotProduct5 - g_fogParams.m_centerPosition.x;
        float sum74 = dotProduct6 - g_fogParams.m_centerPosition.y;
        float sum75 = dotProduct7 - g_fogParams.m_centerPosition.z;
        float dotProduct8 = dot(float3(sum73, sum74, sum75), float3(sum73, sum74, sum75));
        float value112 = rsqrt(dotProduct8);
        float product17 = (0.001 < abs(sum74) ? sum74 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio5 = (1.0 - exp2(-product17)) * g_fogParamsView.x / product17;
        float blended3 = lerp(1.0
            - min(exp2(-(max(dotProduct8 * value112 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio5)),
            1.0), 1.0, value111);

        value116 = mul(float4(float3(dotProduct5, dotProduct6, dotProduct7), 1.0), g_jitteredViewProjMat);
        value117 = normalize(direction.z * instancingStreamSample2.xyz
            + (direction.x * instancingStreamSample.xyz + instancingStreamSample1.xyz * direction.y));
        value118 = normalize(direction1.z * instancingStreamSample2.xyz
            + (direction1.x * instancingStreamSample.xyz + instancingStreamSample1.xyz * direction1.y));
        value119 = normalize(direction2.z * instancingStreamSample2.xyz
            + (direction2.x * instancingStreamSample.xyz + instancingStreamSample1.xyz * direction2.y));
        value120 = g_writeGBufferVelocityBranch
            ? mul(float4(float3(dot(float4(sum17, 1.0),
            float4(instancingStreamSample4.x, instancingStreamSample5.x, instancingStreamSample6.x,
            instancingStreamSample7.x)),
            dot(float4(sum17, 1.0), float4(instancingStreamSample4.y, instancingStreamSample5.y,
            instancingStreamSample6.y, instancingStreamSample7.y)),
            dot(float4(sum17, 1.0), float4(instancingStreamSample4.z, instancingStreamSample5.z,
            instancingStreamSample6.z, instancingStreamSample7.z))), 1.0), g_reprojectionMat).xyw : 0.0;
        value121 = blended3 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
        value122 = 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y;
    }
    else
    {
        dotProduct5 = dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample.x, instancingStreamSample1.x, instancingStreamSample2.x,
            instancingStreamSample3.x));
        dotProduct6 = dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample.y, instancingStreamSample1.y, instancingStreamSample2.y,
            instancingStreamSample3.y));
        dotProduct7 = dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample.z, instancingStreamSample1.z, instancingStreamSample2.z,
            instancingStreamSample3.z));

        float sum76 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum77 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum78 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum79 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
        float sum80 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum81 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum82 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
        float sum83 = sum78 * sum81 - sum76 * sum80;
        float sum84 = sum76 * sum79 - sum77 * sum81;
        float sum85 = sum77 * sum80 - sum78 * sum79;
        float2 value113 = max(saturate((dotProduct7 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
            saturate((dotProduct5 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
        float value114 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct6 * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value113.y, value113.x) : 0.0;
        float sum86 = dotProduct5 - g_fogParams.m_centerPosition.x;
        float sum87 = dotProduct6 - g_fogParams.m_centerPosition.y;
        float sum88 = dotProduct7 - g_fogParams.m_centerPosition.z;
        float dotProduct9 = dot(float3(sum86, sum87, sum88), float3(sum86, sum87, sum88));
        float value115 = rsqrt(dotProduct9);
        float product18 = (0.001 < abs(sum87) ? sum87 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio6 = (1.0 - exp2(-product18)) * g_fogParamsView.x / product18;
        float blended4 = lerp(1.0
            - min(exp2(-(max(dotProduct9 * value115 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio6)),
            1.0), 1.0, value114);

        value116 = mul(float4(float3(dotProduct5, dotProduct6, dotProduct7), 1.0), g_jitteredViewProjMat);
        value117 = normalize(sum76 * instancingStreamSample2.xyz
            + (sum77 * instancingStreamSample.xyz + instancingStreamSample1.xyz * sum78));
        value118 = normalize(sum81 * instancingStreamSample2.xyz
            + (sum79 * instancingStreamSample.xyz + instancingStreamSample1.xyz * sum80));
        value119 = normalize(sum82 * sum85 * instancingStreamSample2.xyz
            + (sum82 * sum83 * instancingStreamSample.xyz + instancingStreamSample1.xyz * (sum82 * sum84)));
        value120 = g_writeGBufferVelocityBranch
            ? mul(float4(float3(dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample4.x, instancingStreamSample5.x, instancingStreamSample6.x,
            instancingStreamSample7.x)),
            dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample4.y, instancingStreamSample5.y, instancingStreamSample6.y,
            instancingStreamSample7.y)),
            dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample4.z, instancingStreamSample5.z, instancingStreamSample6.z,
            instancingStreamSample7.z))), 1.0), g_reprojectionMat).xyw : 0.0;
        value121 = blended4 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
        value122 = 1.0 - blended4 * g_fogParams.m_scatterStartEnabled.y;
    }

    output.sv_position0 = value116;
    output.normal0 = value117;
    output.tangent0 = value118;
    output.texcoord0 = value119;
    output.texcoord1 = float4(input.texcoord0, 0.0, 0.0);
    output.texcoord2 = float3(dotProduct5, dotProduct6, dotProduct7);
    output.texcoord3 = value120;
    output.texcoord4 = float4(value121, value122);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float3 value29;

    if (g_enableVAT)
    {
        uint4 rotTextureSize = fxo_size_g_rotTexture_uint(0u);
        float3 value28;

        if (g_timeMode != 3)
        {
            bool condition = g_timeMode == 2;
            float value = condition ? frac(g_time.x / g_AnimationDuration) : g_AnimationTime;
            float value1 = float(rotTextureSize.y + 0xffffffffu);
            float2 value2 = float2(rotTextureSize.xy);
            float value3 = g_timeMode != 0 ? value : value1 * saturate(value) / value2.y;
            float sum = 1.0 / (value1 + 1.0) + value3;
            float value4 = condition ? value1 * frac(value3) : value1 * saturate(value3);
            float value5 = condition ? value1 * frac(sum) : value1 * saturate(sum);
            int value6 = int(value2.x * input.texcoord1.x);
            int value7 = int(value4);

            value28 = lerp(g_posTexture.Load(int3(value6, value7, 0)).xyz,
                g_posTexture.Load(int3(value6, int(value5), 0)).xyz, frac(value4));
        }
        else
        {
            uint value8 = uint(min(max(g_current_sequence, 0.0), 9.0));
            uint value9 = uint(min(max(g_last_sequence, 0.0), 9.0));
            bool condition1 = value8 == 8u;
            bool condition2 = value8 == 7u;
            bool condition3 = value8 == 6u;
            bool condition4 = value8 == 5u;
            bool condition5 = value8 == 4u;
            bool condition6 = value8 == 3u;
            bool condition7 = value8 == 2u;
            bool condition8 = value8 == 1u;
            bool condition9 = value8 == 0u;
            float3 value10 = condition2 ? g_sequence_7 : condition1 ? g_sequence_8 : g_sequence_9;
            float3 value11 = condition9 ? g_sequence_0 : condition8 ? g_sequence_1 : condition7 ? g_sequence_2
                : condition6 ? g_sequence_3 : condition5 ? g_sequence_4 : condition4 ? g_sequence_5 : condition3
                ? g_sequence_6 : value10;
            float value12 = condition2 ? g_cursor_7 : condition1 ? g_cursor_8 : g_cursor_9;
            float value13 = condition9 ? g_cursor_0 : condition8 ? g_cursor_1 : condition7 ? g_cursor_2 : condition6
                ? g_cursor_3 : condition5 ? g_cursor_4 : condition4 ? g_cursor_5 : condition3 ? g_cursor_6 : value12;
            bool condition10 = value9 == 8u;
            bool condition11 = value9 == 7u;
            bool condition12 = value9 == 6u;
            bool condition13 = value9 == 5u;
            bool condition14 = value9 == 4u;
            bool condition15 = value9 == 3u;
            bool condition16 = value9 == 2u;
            bool condition17 = value9 == 1u;
            bool condition18 = value9 == 0u;
            float3 value14 = condition11 ? g_sequence_7 : condition10 ? g_sequence_8 : g_sequence_9;
            float3 value15 = condition18 ? g_sequence_0 : condition17 ? g_sequence_1 : condition16 ? g_sequence_2
                : condition15 ? g_sequence_3 : condition14 ? g_sequence_4 : condition13 ? g_sequence_5 : condition12
                ? g_sequence_6 : value14;
            float value16 = condition11 ? g_cursor_7 : condition10 ? g_cursor_8 : g_cursor_9;
            float value17 = condition18 ? g_cursor_0 : condition17 ? g_cursor_1 : condition16 ? g_cursor_2
                : condition15 ? g_cursor_3 : condition14 ? g_cursor_4 : condition13 ? g_cursor_5 : condition12
                ? g_cursor_6 : value16;
            float value18 = value15.z == 1.0 ? min(saturate(1.0 - value17), g_blendTime) : g_blendTime;

            if (value9 != value8 && value13 < value18)
            {
                float sum1 = value11.y - value11.x + 1.0;
                float sum2 = value15.y - value15.x + 1.0;
                float sum3 = value17 + sum1 * value13 / sum2;
                float sum4 = 1.0 - value13 / value18;
                bool condition19 = value11.z == 0.0;
                float sum5 = 1.0 / sum1 + value13;
                float value19 = condition19 ? lerp(value11.x, value11.y, frac(value13))
                    : lerp(value11.x, value11.y, saturate(value13));
                float value20 = condition19 ? lerp(value11.x, value11.y, frac(sum5))
                    : lerp(value11.x, value11.y, saturate(sum5));
                int value21 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value22 = int(value19);
                float3 blended = lerp(g_posTexture.Load(int3(value21, value22, 0)).xyz,
                    g_posTexture.Load(int3(value21, int(value20), 0)).xyz, frac(value19));
                bool condition20 = value15.z == 0.0;
                float sum6 = 1.0 / sum2 + sum3;
                float blended1 = lerp(value15.x, value15.y, frac(sum6));
                float blended2 = lerp(value15.x, value15.y, saturate(sum6));
                float value23 = condition20 ? lerp(value15.x, value15.y, frac(sum3))
                    : lerp(value15.x, value15.y, saturate(sum3));
                float4 posTextureSample = g_posTexture.Load(int3(value21, int(value23), 0));

                value28 = lerp(blended, lerp(posTextureSample.xyz,
                    g_posTexture.Load(int3(value21, int(condition20 ? blended1 : blended2), 0)).xyz, frac(value23)),
                    sum4);
            }
            else
            {
                bool condition21 = value11.z == 0.0;
                float sum7 = 1.0 / (value11.y - value11.x + 1.0) + value13;
                float value24 = condition21 ? lerp(value11.x, value11.y, frac(value13))
                    : lerp(value11.x, value11.y, saturate(value13));
                float value25 = condition21 ? lerp(value11.x, value11.y, frac(sum7))
                    : lerp(value11.x, value11.y, saturate(sum7));
                int value26 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value27 = int(value24);

                value28 = lerp(g_posTexture.Load(int3(value26, value27, 0)).xyz,
                    g_posTexture.Load(int3(value26, int(value25), 0)).xyz, frac(value24));
            }
        }

        value29 = value28 * 0.01 + input.position0.xyz;
    }
    else
    {
        value29 = input.position0.xyz;
    }

    output.sv_position0 = mul(float4(mul(float4(value29, 1.0), g_world).xyz, 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

VS_OUTPUT_2 fxo_entry5(VS_INPUT_2 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
    float3 value30;

    if (g_enableVAT)
    {
        bool condition = 0.5 < g_timeRandomizationParams.x;
        float value = frac(sin(dot((float(g_objectID) * 2.3283064e-10).xxx, float3(127.1, 311.7, 783.089)))
            * 43758.547);
        float sum = g_timeRandomizationParams.z - g_timeRandomizationParams.y;
        float sum1 = (condition ? value * (sum < 0.0 ? sum + 1.0 : sum) * g_AnimationDuration
            + g_timeRandomizationParams.y : 0.0) + g_time.x;
        uint4 rotTextureSize = fxo_size_g_rotTexture_uint(0u);
        float3 value29;

        if (g_timeMode != 3)
        {
            bool condition1 = g_timeMode == 2;
            float value1 = condition1 ? frac(sum1 / g_AnimationDuration) : g_AnimationTime;
            float value2 = float(rotTextureSize.y + 0xffffffffu);
            float2 value3 = float2(rotTextureSize.xy);
            float value4 = g_timeMode != 0 ? value1 : value2 * saturate(value1) / value3.y;
            float sum2 = 1.0 / (value2 + 1.0) + value4;
            float value5 = condition1 ? value2 * frac(value4) : value2 * saturate(value4);
            float value6 = condition1 ? value2 * frac(sum2) : value2 * saturate(sum2);
            int value7 = int(value3.x * input.texcoord1.x);
            int value8 = int(value5);

            value29 = lerp(g_posTexture.Load(int3(value7, value8, 0)).xyz,
                g_posTexture.Load(int3(value7, int(value6), 0)).xyz, frac(value5));
        }
        else
        {
            uint value9 = uint(min(max(g_current_sequence, 0.0), 9.0));
            uint value10 = uint(min(max(g_last_sequence, 0.0), 9.0));
            bool condition2 = value9 == 8u;
            bool condition3 = value9 == 7u;
            bool condition4 = value9 == 6u;
            bool condition5 = value9 == 5u;
            bool condition6 = value9 == 4u;
            bool condition7 = value9 == 3u;
            bool condition8 = value9 == 2u;
            bool condition9 = value9 == 1u;
            bool condition10 = value9 == 0u;
            float3 value11 = condition3 ? g_sequence_7 : condition2 ? g_sequence_8 : g_sequence_9;
            float3 value12 = condition10 ? g_sequence_0 : condition9 ? g_sequence_1 : condition8 ? g_sequence_2
                : condition7 ? g_sequence_3 : condition6 ? g_sequence_4 : condition5 ? g_sequence_5 : condition4
                ? g_sequence_6 : value11;
            float value13 = condition3 ? g_cursor_7 : condition2 ? g_cursor_8 : g_cursor_9;
            float value14 = condition10 ? g_cursor_0 : condition9 ? g_cursor_1 : condition8 ? g_cursor_2 : condition7
                ? g_cursor_3 : condition6 ? g_cursor_4 : condition5 ? g_cursor_5 : condition4 ? g_cursor_6 : value13;
            bool condition11 = value10 == 8u;
            bool condition12 = value10 == 7u;
            bool condition13 = value10 == 6u;
            bool condition14 = value10 == 5u;
            bool condition15 = value10 == 4u;
            bool condition16 = value10 == 3u;
            bool condition17 = value10 == 2u;
            bool condition18 = value10 == 1u;
            bool condition19 = value10 == 0u;
            float3 value15 = condition12 ? g_sequence_7 : condition11 ? g_sequence_8 : g_sequence_9;
            float3 value16 = condition19 ? g_sequence_0 : condition18 ? g_sequence_1 : condition17 ? g_sequence_2
                : condition16 ? g_sequence_3 : condition15 ? g_sequence_4 : condition14 ? g_sequence_5 : condition13
                ? g_sequence_6 : value15;
            float value17 = condition12 ? g_cursor_7 : condition11 ? g_cursor_8 : g_cursor_9;
            float value18 = condition19 ? g_cursor_0 : condition18 ? g_cursor_1 : condition17 ? g_cursor_2
                : condition16 ? g_cursor_3 : condition15 ? g_cursor_4 : condition14 ? g_cursor_5 : condition13
                ? g_cursor_6 : value17;
            float value19 = value16.z == 1.0 ? min(saturate(1.0 - value18), g_blendTime) : g_blendTime;

            if (value10 != value9 && value14 < value19)
            {
                float sum3 = value12.y - value12.x + 1.0;
                float sum4 = value16.y - value16.x + 1.0;
                float sum5 = value18 + value14 * sum3 / sum4;
                float sum6 = 1.0 - value14 / value19;
                bool condition20 = value12.z == 0.0;
                float sum7 = value14 + 1.0 / sum3;
                float value20 = condition20 ? lerp(value12.x, value12.y, frac(value14))
                    : lerp(value12.x, value12.y, saturate(value14));
                float value21 = condition20 ? lerp(value12.x, value12.y, frac(sum7))
                    : lerp(value12.x, value12.y, saturate(sum7));
                int value22 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value23 = int(value20);
                float3 blended = lerp(g_posTexture.Load(int3(value22, value23, 0)).xyz,
                    g_posTexture.Load(int3(value22, int(value21), 0)).xyz, frac(value20));
                bool condition21 = value16.z == 0.0;
                float sum8 = 1.0 / sum4 + sum5;
                float blended1 = lerp(value16.x, value16.y, frac(sum8));
                float blended2 = lerp(value16.x, value16.y, saturate(sum8));
                float value24 = condition21 ? lerp(value16.x, value16.y, frac(sum5))
                    : lerp(value16.x, value16.y, saturate(sum5));
                float4 posTextureSample = g_posTexture.Load(int3(value22, int(value24), 0));

                value29 = lerp(blended, lerp(posTextureSample.xyz,
                    g_posTexture.Load(int3(value22, int(condition21 ? blended1 : blended2), 0)).xyz, frac(value24)),
                    sum6);
            }
            else
            {
                bool condition22 = value12.z == 0.0;
                float sum9 = value14 + 1.0 / (value12.y - value12.x + 1.0);
                float value25 = condition22 ? lerp(value12.x, value12.y, frac(value14))
                    : lerp(value12.x, value12.y, saturate(value14));
                float value26 = condition22 ? lerp(value12.x, value12.y, frac(sum9))
                    : lerp(value12.x, value12.y, saturate(sum9));
                int value27 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value28 = int(value25);

                value29 = lerp(g_posTexture.Load(int3(value27, value28, 0)).xyz,
                    g_posTexture.Load(int3(value27, int(value26), 0)).xyz, frac(value25));
            }
        }

        value30 = value29 * 0.01 + input.position0.xyz;
    }
    else
    {
        value30 = input.position0.xyz;
    }

    float3 transformed = mul(float4(value30, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = g_shadowAlgoParams.x * transformed1.w + transformed1.z;
    }
    else
    {
        output.sv_position0.z = transformed1.z;
    }

    output.sv_position0.xyw = transformed1.xyw;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);

    if (ShadowAlgo != 4)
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

PS_OUTPUT_1 fxo_entry6(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform bool DitherTestEnable,
    uniform int ShadowAlgo)
{
    PS_OUTPUT_1 output;

    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else if (ShadowAlgo == 2)
    {
        output.sv_target0 = 1.0;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }

    if (DitherTestEnable)
    {
        uint2 value = uint2(input.sv_position0.xy);

        if (g_ditherCoeff * g_ditherMultiplier * 0.01 - g_ditherMap.Load(int3(int2(value & 7u), 0)).x - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (AlphaTestEnable)
    {
        float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);

        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (ShadowAlgo == 4)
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

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = true; >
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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
            DepthAccess = (g_edgeDrawerModelDrawMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_edgeDrawerModelDrawMode == 2) ? 0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_edgeDrawerModelDrawMode == 0 || g_edgeDrawerModelDrawMode == 3) ? GREATER : LESS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 7;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
            SlopeScaledDepthBias = (g_useSlopeScaledDepthBias) ? 1.0 : 0.0;
            DepthFunc = LEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry5(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry6(alphaTestEnable, ditherTestEnable, g_shadowAlgo);
    }
}

