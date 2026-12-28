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
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < bool exposed = true; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
bool g_applyScreenSpaceMorphing < bool exposed = true; string name = "Apply screen space morphing"; string desc = "Apply screen space morphing for lod transition"; string groupName = "Material Settings.Params"; > = true;
bool g_enableTransmission < bool exposed = true; string name = "Use Transmission"; string groupName = "Material Settings.Params"; >;
float4 g_vertexAnimationParams < bool exposed = true; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; > = float4(0.1, 0.05, 0.0, 0.0);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
float4 g_tintColor < bool exposed = true; string name = "Tint Color"; string groupName = "Material Settings.Shading"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
bool g_useTintColor < bool exposed = true; string name = "Tint Color Enable"; string groupName = "Material Settings.Shading"; >;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float4 g_flagColor < bool exposed = true; > = float4(1.0, 1.0, 1.0, 1.0);
float g_alpha < bool exposed = true; > = 1.0;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_transmissionType : TransmissionType = 1 : [1, 2];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3, 4];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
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
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection int g_cloudsShadowMode < bool exposed = true; > = 0 : [0, 1, 2];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared TextureCube g_PMREM : PMREM;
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
Texture2D diffuseMap2 < bool exposed = true; string name = "Diffuse Map2"; string desc = "The diffuse map2 for the material (alpha for blend)"; string groupName = "Texture Maps"; string fileFilter = "*_AM2.png;*_AM2.tga;*_AM2.dds"; >;
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D normalMap2 < bool exposed = true; string name = "Normal Map 2"; string desc = "The second normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap2 < bool exposed = true; string name = "Metallic and Gloss Map 2"; string desc = "The second metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;

SamplerComparisonState SS_ASMDEPTHATLASSAMPLERLINEAR_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
        ComparisonFunc = LEQUAL;
};
SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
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
SamplerState g_SH3DSml_shared {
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
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler diffuseSampler2Sampler = sampler_state
{
    Texture = diffuseMap2;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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

sampler g_asmDistantIndexSampler = sampler_state
{
    Texture = g_asmDistantIndexTexture;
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

sampler g_cloudsShadowMap0SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap0;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_cloudsShadowMap1SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler normalMap2Sampler = sampler_state
{
    Texture = normalMap2;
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

float4 fxo_size_g_cloudsShadowMap0(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_cloudsShadowMap0.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

float4 fxo_size_g_cloudsShadowMap1(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_cloudsShadowMap1.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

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
};

struct VS_OUTPUT_1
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable)
{
    PS_OUTPUT output;

    output.sv_target0 = 1.0;

    if (AlphaTestEnable)
    {
        float2 value = input8 ? tex2D(normalSmlSampler, input.texcoord1.xy).xz
            : tex2D(normalMap2Sampler, input.texcoord1.xy).xz;

        if ((g_useNormalPackDXT1 ? value.y : value.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform int CloudsShadowMode, uniform int ShGridQuality, uniform int TransmissionType)
{
    PS_OUTPUT output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord1.xy);
    float4 normalMap2Sample = normalMap2.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord1.xy);
    float3 value = input8 ? normalMapSample.xyw : normalMap2Sample.xyw;
    float3 value1 = input8 ? tex2D(metallicGlossSmlSampler, input.texcoord1.xy).xyz
        : metallicGlossMap2.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord1.xy).xyz;
    float4 value2 = input8 ? tex2D(albedoSmlSampler, input.texcoord1.xy)
        : tex2D(diffuseSampler2Sampler, input.texcoord1.xy);
    float3 blended = lerp(value2.xyz, g_tintColor.xyz, (1.0 - value2.w) * (g_useTintColor ? 1.0 : 0.0));
    float3 blended1 = lerp(g_flagColor.xyz, 1.0, value2.w);
    float3 product = blended * blended1;

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 product1 = blended * blended1;
        float3 sum = product1 - 0.5;

        product = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum + 0.5, product1, min(abs(sum * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float sum1 = (g_useNormalPackDXT1 ? value.x : value.z) * 2.0 - 1.0;
    float sum2 = value.y * 2.0 - 1.0;
    float dotProduct = dot(float2(sum1, sum2), float2(sum1, sum2));
    float3 sum3 = sqrt(1.0 - min(dotProduct, 1.0)) * (input8 ? input.normal0 : -input.normal0)
        + (sum1 * input.tangent0 + sum2 * input.texcoord0);
    float value3;

    if (ShGridQuality != 3)
    {
        value3 = rsqrt(dot(sum3.yzx, sum3.yzx));
    }
    else
    {
        value3 = rsqrt(dot(sum3, sum3));
    }

    float value4 = g_enableTransmission ? value1.z : 0.0;
    float3 power = pow(product, g_gammaCorrection.x);
    float power1 = pow(g_enableAO ? 0.235 : value1.y, g_gammaCorrection.x);
    float value7;

    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord2, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord2, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value5 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value6 = condition1 ? transformed1 : transformed;
        float2 sum4 = floor(abs(value5.w)) * g_asmParams.xy * value6.xy + value5.xy;
        float sum5 = value5.z + value6.z;
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4, sum5);
        float3 sum6 = g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum4.xyx;
        float product2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.xy, sum5)
            * 0.110858;
        float3 sum7 = g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum4.xyy;
        float sum8 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.xy, sum5)
            * 0.110858 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.zy,
            sum5) * 0.110858 + (asmDepthAtlasTextureSample * 0.120892 + product2));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.xz, sum5);
        float3 sum9 = g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum4.xyx;
        float sum10 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.zy, sum5)
            * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.xy, sum5)
            * 0.11105 + (asmDepthAtlasTextureSample1 * 0.110858 + sum8));
        float sum11 = sum4.y - g_asmParams.y * 0.84;

        value7 = condition ? g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(sum9.x, sum11), sum5) * 0.11105
            + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum9.z, sum11),
            sum5) * 0.11105 + sum10) : 1.0;
    }
    else
    {
        value7 = 1.0;
    }

    float sum12 = 1.0 - (1.0 - (g_enableAO ? value1.y : 1.0));
    bool condition2 = g_lightingQuality < 2 && 0.01 < value4;
    float value10 = max(product.z, product.y);
    float value11;

    if (ShGridQuality != 3)
    {
        value11 = max(product.x, value10);
    }
    else
    {
        value11 = max(value10, product.x);
    }

    float sum13 = value11 + 0.00001;
    float3 ratio = product / sum13;
    float3 direction2 = normalize(g_cameraPos.xyz - input.texcoord2);
    float sum15 = 1.0 - value1.x * value1.x;
    float value14 = min(power1 * power1 * 3.2, 1.0);
    float3 sum16 = value14 * (power / (max(power.x, max(power.z, power.y)) + 0.004) - 1.0) + 1.0;
    float product6 = sum15 * sum15;
    float value19 = max(product6 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
    float factor = saturate(value1.x * 1.35);
    float product15 = product6 * product6;
    float value23 = min(power1 * 50.0, 1.0);
    float3 product19 = value4 * (ratio * saturate(sum13 * 1.5));

    if (TransmissionType == 2)
    {
        product19 *= ratio;
    }

    float product20 = sum12 * sum12;
    float4 factor1 = saturate((input.texcoord2.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value27 = max(factor1.yw, factor1.xz);
    float value28 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord2.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value27.y, value27.x) : 0.0;
    float3 sum31 = input.texcoord2 - g_fogParams.m_centerPosition.xyz;
    float dotProduct16 = dot(sum31, sum31);
    float value29 = rsqrt(dotProduct16);
    float product21 = (0.001 < abs(sum31.y) ? sum31.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product21)) * g_fogParamsView.x / product21;
    float blended7 = lerp(1.0
        - min(exp2(-(max(dotProduct16 * value29 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0),
        1.0, value28);
    float3 product22 = blended7 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    float sum32 = 1.0 - blended7 * g_fogParams.m_scatterStartEnabled.y;

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? (input8 ? normalMapSample.z : normalMap2Sample.z) : value.x) - float(alphaReference)
            * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float dotProduct1, dotProduct2, dotProduct3, dotProduct4, dotProduct5, dotProduct6, sum17, blended2, dotProduct7,
        sum22, sum25, sum28, sum18, sum19, dotProduct8, dotProduct9, sum23, sum24, sum26, sum27, sum29, sum30;
    float3 direction, direction1;
    float4 shGrid3DSample1;

    if (ShGridQuality == 3)
    {
        direction = normalize(sum3);
        dotProduct1 = dot(-direction2, direction);
        dotProduct3 = dot(direction2, direction);
        dotProduct4 = dot(g_sh9[0].wyz, direction);
        dotProduct5 = dot(g_sh9[1].wyz, direction);
        dotProduct6 = dot(g_sh9[2].wyz, direction);

        float4 product7 = direction.yzzx * direction.xyzz;
        float3 product8 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);

        sum17 = product8.x + dot(g_sh9[3], product7);
        sum18 = product8.y + dot(g_sh9[4], product7);
        sum19 = product8.z + dot(g_sh9[5], product7);
    }
    else
    {
        direction1 = normalize(sum3.yzx);
        dotProduct2 = dot(-direction2.yzx, direction1);
        dotProduct3 = dot(direction2.yzx, direction1);

        float2 sum20 = input.texcoord2.xz * g_shGridSize.zw - g_shGridSize.xy;
        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.8125), 0.0);
        bool2 condition3 = sum20 < 0.0;
        bool condition4 = condition3.y || condition3.x;
        bool2 condition5 = 1.0 < sum20;

        blended2 = lerp(saturate((input.texcoord2.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition5.y
            || condition5.x || condition4 ? 1.0 : 0.0);
        shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, ShGridQuality <= 1 ? 0.3125 : 0.9375),
            0.0);

        if (ShGridQuality <= 1)
        {
            dotProduct7 = dot(g_sh9[0], float4(1.0, direction1));
            dotProduct8 = dot(g_sh9[1], float4(1.0, direction1));
            dotProduct9 = dot(g_sh9[2], float4(1.0, direction1));

            float4 blended4 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.0625), 0.0), g_sh9[0],
                blended2);
            float4 blended5 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.1875), 0.0), g_sh9[1],
                blended2);
            float4 blended6 = lerp(shGrid3DSample1, g_sh9[2], blended2);
            float dotProduct13 = dot(blended4.yzw, direction1);
            float dotProduct14 = dot(blended5.yzw, direction1);
            float dotProduct15 = dot(blended6.yzw, direction1);

            sum25 = dotProduct13 + blended4.x;
            sum26 = dotProduct14 + blended5.x;
            sum27 = dotProduct15 + blended6.x;
            sum28 = blended4.x - dotProduct13;
            sum29 = blended5.x - dotProduct14;
            sum30 = blended6.x - dotProduct15;

            if (ShGridQuality == 0)
            {
                float4 product9 = direction1.xyyz * direction1.zxyy;
                float sum21 = direction1.z * direction1.z - direction1.x * direction1.x;
                float3 product10 = g_sh9[6].xyz * sum21;
                float3 product11 = lerp(shGrid3DSample.xyz, g_sh9[6].xyz, blended2) * sum21;

                sum22 = product11.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.4375), 0.0),
                    g_sh9[3], blended2), product9);
                sum23 = product11.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.5625), 0.0),
                    g_sh9[4], blended2), product9);
                sum24 = product11.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.6875), 0.0),
                    g_sh9[5], blended2), product9);
                dotProduct7 += product10.x + dot(g_sh9[3], product9);
                dotProduct8 += product10.y + dot(g_sh9[4], product9);
                dotProduct9 += product10.z + dot(g_sh9[5], product9);
                sum28 += sum22;
            }
        }
    }

    if (ShGridQuality == 3)
    {
        sum28 = sum17 + (g_sh9[0].x - dotProduct4);
    }
    else if (ShGridQuality == 0)
    {
        sum29 += sum23;
    }

    if (ShGridQuality == 3)
    {
        sum29 = sum18 + (g_sh9[1].x - dotProduct5);
    }
    else if (ShGridQuality == 0)
    {
        sum30 += sum24;
    }

    float3 value12;

    if (ShGridQuality == 3)
    {
        sum30 = sum19 + (g_sh9[2].x - dotProduct6);
        direction1 = direction.yzx;
    }
    else
    {
        value12 = direction1 * -(dotProduct2 * 2.0);
    }

    if (ShGridQuality == 3)
    {
        value12 = direction.yzx * -(dotProduct1 * 2.0);
    }

    float3 sum14 = value12 - direction2.yzx;
    float value13 = abs(dotProduct3);
    float value18 = abs(dotProduct3) * 2.0;
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, factor * (sum14.zxy - sum3 * value3) + direction1.zxy,
        (min(value18, 1.0) * 0.5 + 0.5) * value19);
    float3 value20 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz) * 0.125
        : pMREMSample.xyz;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum15, abs(dotProduct3)), 0.0, 0.0));
    float blended8 = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power1);
    float blended9 = lerp(blended8, min(blended8, 0.045), condition2 ? 1.0 : 0.0);
    float factor2 = saturate(envBRDFLutSample.z - value14);
    float factor3 = saturate(sum12 + (pow(sum12 + abs(dotProduct3), exp2(product15 * -16.0 - 1.0)) - 1.0));
    float value9, value45;

    if (CloudsShadowMode != 0)
    {
        float2 transformed2 = mul(float4(input.texcoord2, 1.0), g_cloudsShadowProjMat0).xy;
        float vectorLength = length(input.texcoord2 - g_cameraPos.xyz);
        float product3 = vectorLength
            * (length(float3(g_cloudsShadowProjMat0[0].x, g_cloudsShadowProjMat0[1].x, g_cloudsShadowProjMat0[2].x))
            * fxo_size_g_cloudsShadowMap0(0u).x / g_viewPort.w);
        float product5 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
            float4(transformed2, 0.0, max(log2(product3 * g_cameraPos.w * 10.0), 0.0))).w * g_cloudsShadowParams.x;
        float product4, value8;
        float2 transformed3;

        if (CloudsShadowMode == 2)
        {
            transformed3 = mul(float4(input.texcoord2, 1.0), g_cloudsShadowProjMat1).xy;

            float vectorLength1 = length(float3(g_cloudsShadowProjMat1[0].x, g_cloudsShadowProjMat1[1].x,
                g_cloudsShadowProjMat1[2].x));

            product4 = vectorLength * (vectorLength1 * fxo_size_g_cloudsShadowMap1(0u).x / g_viewPort.w)
                * g_cameraPos.w * 10.0;
        }
        else
        {
            value8 = saturate(product5);
        }

        if (CloudsShadowMode == 2)
        {
            value8 = saturate(product5
                + tex2Dlod(g_cloudsShadowMap1SmlSampler, float4(transformed3, 0.0, max(log2(product4), 0.0))).w
                * g_cloudsShadowParams.y);
        }

        value45 = min(value7, 1.0 - value8);
    }
    else
    {
        value9 = min(value7, 1.0);
    }

    float dotProduct10, dotProduct11, dotProduct12, blended3;

    if (ShGridQuality == 2)
    {
        blended3 = lerp(dot(shGrid3DSample1, float4(1.0, direction1)), 1.0, blended2);
        dotProduct10 = dot(g_sh9[0].yzw, direction1);
        dotProduct11 = dot(g_sh9[1].yzw, direction1);
        dotProduct12 = dot(g_sh9[2].yzw, direction1);
    }
    else if (ShGridQuality == 0)
    {
        sum25 += sum22;
    }

    if (ShGridQuality == 2)
    {
        sum25 = dotProduct10 + g_sh9[0].x;
    }
    else if (ShGridQuality == 3)
    {
        sum25 = sum17 + (dotProduct4 + g_sh9[0].x);
    }
    else if (ShGridQuality == 0)
    {
        sum26 += sum23;
    }

    if (ShGridQuality == 2)
    {
        sum26 = dotProduct11 + g_sh9[1].x;
    }
    else if (ShGridQuality == 3)
    {
        sum26 = sum18 + (dotProduct5 + g_sh9[1].x);
    }
    else if (ShGridQuality == 0)
    {
        sum27 += sum24;
    }

    if (ShGridQuality == 2)
    {
        sum27 = dotProduct12 + g_sh9[2].x;
    }
    else if (ShGridQuality == 3)
    {
        sum27 = sum19 + (dotProduct6 + g_sh9[2].x);
    }

    float value15 = max(sum25, 0.0001);
    float value16 = max(sum26, 0.0001);
    float value17 = max(sum27, 0.0001);
    float product12 = sum12 * value15;
    float product13 = sum12 * value16;
    float product14 = sum12 * value17;

    if (ShGridQuality == 2)
    {
        product12 *= blended3;
        product13 *= blended3;
        product14 *= blended3;
    }

    float product16 = power.x * product12;
    float product17 = power.y * product13;
    float product18 = power.z * product14;
    float value24;

    if (ShGridQuality != 2)
    {
        value24 = max(sum28, 0.0001);
    }
    else
    {
        value24 = blended3 * max(g_sh9[0].x - dotProduct10, 0.0001);
    }

    float value25;

    if (ShGridQuality != 2)
    {
        value25 = max(sum29, 0.0001);
    }
    else
    {
        value25 = blended3 * max(g_sh9[1].x - dotProduct11, 0.0001);
    }

    float value26;

    if (ShGridQuality != 2)
    {
        value26 = max(sum30, 0.0001);
    }
    else
    {
        value26 = blended3 * max(g_sh9[2].x - dotProduct12, 0.0001);
    }

    float value21;

    if (ShGridQuality <= 1)
    {
        blended3 = min(value15 / max(dotProduct7, 0.0001), 1.0);
        value21 = min(value16 / max(dotProduct8, 0.0001), 1.0);
    }
    else if (ShGridQuality == 2)
    {
        value21 = blended3;
    }

    float value22;

    if (ShGridQuality <= 1)
    {
        value22 = min(value17 / max(dotProduct9, 0.0001), 1.0);
    }
    else if (ShGridQuality == 2)
    {
        value22 = blended3;
    }

    float value30;

    if (ShGridQuality != 3)
    {
        value30 = lerp(product16, value20.x * blended3, factor3);
    }
    else
    {
        value30 = factor3 * (value20.x - product12 * power.x) + product16;
    }

    float value31;

    if (ShGridQuality != 3)
    {
        value31 = lerp(product17, value20.y * value21, factor3);
    }
    else
    {
        value31 = factor3 * (value20.y - product13 * power.y) + product17;
    }

    float value32;

    if (ShGridQuality != 3)
    {
        value32 = lerp(product18, value20.z * value22, factor3);
    }
    else
    {
        value32 = factor3 * (value20.z - product14 * power.z) + product18;
    }

    float sum33 = blended9 * (sum16.x * value30) * value23
        + (product16 * factor2 + (condition2 ? product20 * (product19.x * value24) : 0.0));
    float sum34 = blended9 * (sum16.y * value31) * value23
        + (product17 * factor2 + (condition2 ? product20 * (product19.y * value25) : 0.0));
    float sum35 = blended9 * (sum16.z * value32) * value23
        + (product18 * factor2 + (condition2 ? product20 * (product19.z * value26) : 0.0));

    if (CloudsShadowMode == 0)
    {
        if (0.0 < value9)
        {
            float3 product23 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction3 = normalize(direction2 - g_sunLight.m_dir);
            float dotProduct17 = dot(direction1.zxy, -g_sunLight.m_dir);
            float factor4 = saturate(dotProduct17);
            float factor5 = saturate(dot(direction1.zxy, direction3));
            float dotProduct18 = dot(-g_sunLight.m_dir, direction3);
            bool condition6 = g_lightingQuality >= 2;
            float sum36 = sum15 * sum15 + max(0.3 - abs(value1.x) * 1.3, 0.0);
            float value33 = max(sum36, 0.01597927);
            float value34 = min(value33 * value33, 1.0);
            float product24 = value34 * value34;
            float sum37 = (factor5 * product24 - factor5) * factor5 + 1.0;
            float ratio2 = product24 / (sum37 * sum37 * 3.1415925);
            float product25 = value34 * 0.5;
            float sum38 = 1.0 - value34 * 0.5;
            float value35 = condition6 ? 0.25 / max(value13, factor4) : 0.25
                / ((value13 * sum38 + product25) * (factor4 * sum38 + product25) + 1.1755e-38);
            float value36 = exp2(dotProduct18 * (dotProduct18 * -5.55473 - 6.98316));
            float3 value37 = condition6 ? sum16 * lerp(power1, 1.0, value36) : (1.0 - power1 * sum16) * value36
                + power1 * sum16;
            float sum39 = sum36 * (dotProduct18 * dotProduct18) * 2.5 - 1.0;
            float product26 = value13 * (value13 * -5.55473 - 6.98316);
            float product27 = factor4 * (factor4 * -5.55473 - 6.98316);
            float value38 = condition6 ? 0.3183099 : (sum39 * exp2(product27) + 1.0) * (sum39 * exp2(product26) + 1.0)
                * 0.3183099;
            float sum40 = 1.0 - value14;
            float value43;
            float2 value44;

            if (condition2)
            {
                float factor6 = saturate(dot(direction2, g_sunLight.m_dir));
                float3 product28 = ratio * ratio;
                float3 product29 = value4 * product28;
                float product31, sum42, value39;
                float3 product35;

                if (TransmissionType == 2)
                {
                    float sum41 = (1.0 - value4) * 0.2 + 0.8;
                    float product30 = sum41 * sum41;

                    product31 = product30 * product30;
                    sum42 = (factor6 * product31 - factor6) * factor6 + 1.0;

                    float sum43 = dotProduct17 * 0.5 + 0.5;
                    float3 sum44 = 1.0 - product28 * value4;
                    float3 product33 = sum44 * 4.0;

                    product35 = (factor4 * sum44 + product29)
                        * (min(sum43 * sum43 + 0.75, 1.0) * product33 - product33 + 1.0);
                }
                else
                {
                    value39 = factor6 * factor6;
                }

                if (TransmissionType == 2)
                {
                    value39 = product31 / (sum42 * sum42 * 3.1415925);
                }

                float3 product32 = saturate(-dotProduct17) * (value39 * product29);
                float value41;

                if (TransmissionType == 1)
                {
                    value41 = lerp(value4, 1.0, factor4);
                }
                else
                {
                    value41 = product35.x;
                }

                float product37 = sum13 * (value41 - factor4);
                float value40;
                float3 product34, product36;

                if (TransmissionType == 1)
                {
                    product34 = product32 * 0.47746485;
                    product36 = product28 * 0.3183099;
                    value40 = product34.x;
                }
                else
                {
                    value40 = product32.x;
                }

                float value42;

                if (TransmissionType == 1)
                {
                    value42 = product36.x;
                }
                else
                {
                    value42 = 0.3183099;
                }

                if (TransmissionType == 1)
                {
                    value44 = (product37 + product34.yz) * product36.yz;
                }
                else
                {
                    value44 = (sum13 * (product35.yz - factor4) + product32.yz) * 0.3183099;
                }

                value43 = (product37 + value40) * value42;
            }
            else
            {
                value44 = 0.0;
                value43 = 0.0;
            }

            float3 sum45 = power * (factor4 * (value38 * sum40)) + factor4 * (value23 * (ratio2 * value35) * value37);
            float2 product38 = product23.yz * (value44 + sum45.yz) * value9;

            sum34 += product38.x;
            sum33 += product23.x * (value43 + sum45.x) * value9;
            sum35 += product38.y;
        }
    }
    else if (0.0 < value45)
    {
        float3 product39 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float3 direction4 = normalize(direction2 - g_sunLight.m_dir);
        float dotProduct19 = dot(direction1.zxy, -g_sunLight.m_dir);
        float factor7 = saturate(dotProduct19);
        float factor8 = saturate(dot(direction1.zxy, direction4));
        float dotProduct20 = dot(-g_sunLight.m_dir, direction4);
        bool condition7 = g_lightingQuality >= 2;
        float sum46 = sum15 * sum15 + max(0.3 - abs(value1.x) * 1.3, 0.0);
        float value46 = max(sum46, 0.01597927);
        float value47 = min(value46 * value46, 1.0);
        float product40 = value47 * value47;
        float sum47 = (factor8 * product40 - factor8) * factor8 + 1.0;
        float ratio3 = product40 / (sum47 * sum47 * 3.1415925);
        float product41 = value47 * 0.5;
        float sum48 = 1.0 - value47 * 0.5;
        float value48 = condition7 ? 0.25 / max(value13, factor7) : 0.25
            / ((value13 * sum48 + product41) * (factor7 * sum48 + product41) + 1.1755e-38);
        float value49 = exp2(dotProduct20 * (dotProduct20 * -5.55473 - 6.98316));
        float3 value50 = condition7 ? sum16 * lerp(power1, 1.0, value49) : (1.0 - power1 * sum16) * value49 + power1
            * sum16;
        float sum49 = sum46 * (dotProduct20 * dotProduct20) * 2.5 - 1.0;
        float product42 = value13 * (value13 * -5.55473 - 6.98316);
        float product43 = factor7 * (factor7 * -5.55473 - 6.98316);
        float value51 = condition7 ? 0.3183099 : (sum49 * exp2(product43) + 1.0) * (sum49 * exp2(product42) + 1.0)
            * 0.3183099;
        float sum50 = 1.0 - value14;
        float value56;
        float2 value57;

        if (condition2)
        {
            float factor9 = saturate(dot(direction2, g_sunLight.m_dir));
            float3 product44 = ratio * ratio;
            float3 product45 = value4 * product44;
            float product47, sum52, value52;
            float3 product51;

            if (TransmissionType == 2)
            {
                float sum51 = (1.0 - value4) * 0.2 + 0.8;
                float product46 = sum51 * sum51;

                product47 = product46 * product46;
                sum52 = (factor9 * product47 - factor9) * factor9 + 1.0;

                float sum53 = dotProduct19 * 0.5 + 0.5;
                float3 sum54 = 1.0 - product44 * value4;
                float3 product49 = sum54 * 4.0;

                product51 = (factor7 * sum54 + product45)
                    * (min(sum53 * sum53 + 0.75, 1.0) * product49 - product49 + 1.0);
            }
            else
            {
                value52 = factor9 * factor9;
            }

            if (TransmissionType == 2)
            {
                value52 = product47 / (sum52 * sum52 * 3.1415925);
            }

            float3 product48 = saturate(-dotProduct19) * (value52 * product45);
            float value54;

            if (TransmissionType == 1)
            {
                value54 = lerp(value4, 1.0, factor7);
            }
            else
            {
                value54 = product51.x;
            }

            float product53 = sum13 * (value54 - factor7);
            float value53;
            float3 product50, product52;

            if (TransmissionType == 1)
            {
                product50 = product48 * 0.47746485;
                product52 = product44 * 0.3183099;
                value53 = product50.x;
            }
            else
            {
                value53 = product48.x;
            }

            float value55;

            if (TransmissionType == 1)
            {
                value55 = product52.x;
            }
            else
            {
                value55 = 0.3183099;
            }

            value56 = (product53 + value53) * value55;

            if (TransmissionType == 1)
            {
                value57 = (product53 + product50.yz) * product52.yz;
            }
            else
            {
                value57 = (sum13 * (product51.yz - factor7) + product48.yz) * 0.3183099;
            }
        }
        else
        {
            value56 = 0.0;
            value57 = 0.0;
        }

        float3 sum55 = power * (factor7 * (value51 * sum50)) + factor7 * (value23 * (ratio3 * value48) * value50);
        float2 product54 = product39.yz * (value57 + sum55.yz) * value45;

        sum33 += product39.x * (value56 + sum55.x) * value45;
        sum34 += product54.x;
        sum35 += product54.y;
    }

    output.sv_target0 = float4(sum33 * sum32 + product22.x, sum34 * sum32 + product22.y, sum35 * sum32 + product22.z,
        g_alpha);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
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

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT output;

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

    if (AlphaTestEnable)
    {
        float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);

        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569
            - 1e-08 < 0.0)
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

technique ColorPostParticles < int renderType = 0; int channelType = 5; bool skinned = false; bool instanced = false; bool dualUV = true; >
{
    pass Pass0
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
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable);
    }
    pass Pass1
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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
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
        PixelShader = compile ps_4_0 fxo_entry2(alphaTestEnable, g_cloudsShadowMode, g_shGridQuality, g_transmissionType);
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
        VertexShader = compile vs_4_0 fxo_entry3(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_shadowAlgo);
    }
}

