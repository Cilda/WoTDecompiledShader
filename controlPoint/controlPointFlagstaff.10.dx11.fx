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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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
float4x4 g_vtFrustum0IndirectionTexMat;
float4x4 g_vtFrustum1IndirectionTexMat;
float4 g_vtFrustum0Params;
float4 g_vtFrustum1Params;
float4 g_vtAtlas0Params;
float4 g_vtAtlas1Params;
float4 g_vtAtlas2Params;
float4 g_vtSlowCacheAtlas0Params;
float4 g_vtSlowCacheAtlas1Params;
float4 g_vtSlowCacheAtlas2Params;
float4 g_vtParams;
float4 g_vtSpaceSize;
AFCascade g_afCascade0[3];
AFCascade g_afCascade1[3];
AFCascade g_afCascade2[3];
AFCascade g_afCascade3[3];
AFCascade g_afCascadeHistory0[3];
AFCascade g_afCascadeHistory1[3];
AFCascade g_afCascadeHistory2[3];
AFCascade g_afCascadeHistory3[3];
float g_afElementsMask[11];
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4 g_vtAtlas3Params;
float4 g_vtSlowCacheAtlas3Params;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
float g_vtDisplacementDistance;
float g_edgeDrawerData < bool exposedRuntime = true; >;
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
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
float g_timeShift < bool exposed = true; string name = "Emission time shift"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float4 angleFalloffParams < bool exposed = true; string GroupName = "Shading Settings.Alpha Settings"; string xName = "Range Min"; string xControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; string yName = "Range Max"; string yControl = "Slider"; float4 yRange = {0, 1, 0.01, 2}; string zName = "Falloff"; string zControl = "Slider"; float4 zRange = {0, 5, 1, 2}; > = float4(1.0, 1.0, 1.0, 0.0);
float g_deferredMult < bool exposed = true; string groupName = "Shading Settings.Color Settings"; string Name = "Deferred Multiplier"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; > = 1.0;
float g_deferredMultEnvDep < bool exposed = true; string groupName = "Shading Settings.Color Settings"; string Name = "Weather Dependent Deferred Multiplier"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; > = 1.0;
float g_forwardMult < bool exposed = true; string groupName = "Shading Settings.Color Settings"; string Name = "Forward Multiplier"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; > = 1.0;
float g_forwardMultEnvDep < bool exposed = true; string groupName = "Shading Settings.Color Settings"; string Name = "Weather Dependent Forward Multiplier"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; > = 1.0;
float g_chromaOffsetGreen < bool exposed = true; string groupName = "Shading Settings.Color Settings.Versicolor Mode"; string Name = "G Chroma Offset"; string Control = "Slider"; float4 Range = {-1, 1, 0.01, 2}; >;
float g_chromaOffsetBlue < bool exposed = true; string groupName = "Shading Settings.Color Settings.Versicolor Mode"; string Name = "B Chroma Offset"; string Control = "Slider"; float4 Range = {-1, 1, 0.01, 2}; >;
float g_zeroPhaseLum < bool exposed = true; string groupName = "Shading Settings.Animation Settings"; string Name = "Zero Phase Luminance"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; > = 1.0;
float g_contrast < bool exposed = true; string groupName = "Shading Settings.Animation Settings"; string Name = "Contrast"; string Control = "Slider"; float4 Range = {1, 5, 1, 2}; > = 1.0;
float g_offsetBlack < bool exposed = true; string groupName = "Shading Settings.Animation Settings"; string Name = "Black Offset Deferred"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; >;
float g_offsetBlackFwd < bool exposed = true; string groupName = "Shading Settings.Animation Settings"; string Name = "Black Offset Forward"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; >;
int patternNumber < bool exposed = true; string groupName = "Shading Settings.Animation Settings.Pattern Settings"; string name = "Pattern's Number"; string desc = "Change in case of deliberate use of pattern texture with a height of more than one texel"; > = 1;
float waveLen < bool exposed = true; string groupName = "Shading Settings.Animation Settings.Pulse Settings"; string name = "Wave Length"; string control = "Slider"; float4 range = {0, 5, 0.01, 2}; > = 2.0;
float4 g_tint < bool exposed = true; string xyzName = "Tint"; string groupName = "Emissive"; string alphaMode = "Alpha"; string xyzControl = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float speed < bool exposed = true; string groupName = "Emissive"; string name = "Animation Speed"; string control = "Slider"; float4 range = {-5, 5, 0.01, 2}; > = 1.0;
float g_alpha < bool exposed = true; string name = "Alpha"; string Control = "Slider"; float4 Range = {0, 1, 0.001, 3}; > = 1.0;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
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
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtAtlas3Texture;
Texture2D g_vtSlowCacheAtlas3Texture;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D pattern < bool exposed = true; string name = "Pattern"; string groupName = "Shading Settings.Animation Settings.Pattern Settings"; >;
Texture2D phaseMap < bool exposed = true; string name = "Control Map"; string groupName = "Shading Settings.Animation Settings.Pulse Settings"; >;
Texture2D emissionMap < bool exposed = true; string name = "Emission Color Map"; string desc = "Emission color map for the material"; string groupName = "Shading Settings"; >;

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

sampler emissionMapSampler = sampler_state
{
    Texture = emissionMap;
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

sampler phaseMapSampler = sampler_state
{
    Texture = phaseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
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

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product = sum1 * sum5;
    float product1 = sum2 * sum3;
    float sum7 = sum2 * sum5 - sum * sum4;
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum8 = transformed - g_fogParams.m_centerPosition.xyz;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float dotProduct = dot(sum8, sum8);
    float product2 = (0.001 < abs(sum8.y) ? sum8.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);

    output.sv_position0 = mul(float4(transformed, 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(mul(float3(sum1, sum2, sum), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(sum3, sum4, sum5), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(sum6 * sum7, sum6 * (sum * sum3 - product), sum6
        * (sum1 * sum4 - product1)), (float3x3)g_world));
    output.texcoord4 = transformed;
    output.texcoord5 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform int CloudsShadowMode)
{
    PS_OUTPUT output;

    if (tex2Dlod(g_hierarchicalZMapSampler, float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0)).x
        * g_farPlane.x < input.sv_position0.w)
    {
        discard;
    }

    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
    float3 sum = g_cameraPos.xyz - input.texcoord4;
    float3 direction = normalize(sum);
    float sum1 = 1.0 - sum.y * rsqrt(dot(sum, sum));
    float3 product = diffuseMapSample.xyz * float3(0.6, 0.75, 0.7);
    float4 emissionMapSample = tex2D(emissionMapSampler, input.texcoord0);
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float sum2 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum3 = normalMapSample.y * 2.0 - 1.0;
    float3 sum4 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0)) * input.texcoord1
        + (sum2 * input.texcoord2 + sum3 * input.texcoord3);
    float value = rsqrt(dot(sum4, sum4));
    float3 direction1 = normalize(sum4);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float3 value1 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 product1 = diffuseMapSample.xyz * float3(0.6, 0.75, 0.7);
        float3 sum5 = product1 - 0.5;

        product = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum5 + 0.5, product1, min(abs(sum5 * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float3 power = pow(product, g_gammaCorrection.x);
    float power1 = pow(value1.z, g_gammaCorrection.x);
    float value4;

    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value2 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value3 = condition1 ? transformed1 : transformed;
        float2 sum6 = floor(abs(value2.w)) * g_asmParams.xy * value3.xy + value2.xy;
        float sum7 = value2.z + value3.z;
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6, sum7);
        float3 sum8 = g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum6.xyx;
        float product2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum8.xy, sum7)
            * 0.110858;
        float3 sum9 = g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum6.xyy;
        float sum10 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.xy, sum7)
            * 0.110858 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum8.zy,
            sum7) * 0.110858 + (asmDepthAtlasTextureSample * 0.120892 + product2));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.xz, sum7);
        float3 sum11 = g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum6.xyx;
        float sum12 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum11.zy, sum7)
            * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum11.xy,
            sum7) * 0.11105 + (asmDepthAtlasTextureSample1 * 0.110858 + sum10));
        float sum13 = sum6.y - g_asmParams.y * 0.84;

        value4 = condition ? g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(sum11.x, sum13), sum7) * 0.11105
            + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum11.z, sum13),
            sum7) * 0.11105 + sum12) : 1.0;
    }
    else
    {
        value4 = 1.0;
    }

    float dotProduct = dot(-direction, direction1);
    float3 sum14 = direction1 * -(dotProduct * 2.0) - direction;
    float dotProduct1 = dot(direction, direction1);
    float sum15 = 1.0 - value1.y * value1.y;
    float value7 = min(power1 * power1 * 3.2, 1.0);
    float3 sum16 = value7 * (power / (max(power.x, max(power.z, power.y)) + 0.004) - 1.0) + 1.0;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum15, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power1);
    float product6 = sum15 * sum15;
    float4 product7 = direction1.yzzx * direction1.xyzz;
    float3 product8 = g_sh9[6].xyz * (direction1.x * direction1.x - direction1.y * direction1.y);
    float product9 = value1.x
        * max(product8.x + dot(g_sh9[3], product7) + (dot(g_sh9[0].wyz, direction1) + g_sh9[0].x), 0.0001);
    float product10 = value1.x
        * max(product8.y + dot(g_sh9[4], product7) + (dot(g_sh9[1].wyz, direction1) + g_sh9[1].x), 0.0001);
    float product11 = value1.x
        * max(product8.z + dot(g_sh9[5], product7) + (dot(g_sh9[2].wyz, direction1) + g_sh9[2].x), 0.0001);
    float sum17 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float value8 = max(product6 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(value1.y * 1.35) * (sum14 - sum4 * value)
        + direction1, sum17 * value8);
    float3 value9 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz) * 0.125
        : pMREMSample.xyz;
    float product12 = product6 * product6;
    float factor = saturate(value1.x + (pow(value1.x + abs(dotProduct1), exp2(product12 * -16.0 - 1.0)) - 1.0));
    float product13 = power.x * product9;
    float product14 = power.y * product10;
    float product15 = power.z * product11;
    float factor1 = saturate(envBRDFLutSample.z - value7);
    float value10 = min(power1 * 50.0, 1.0);
    float sum18 = product13 * factor1 + value10
        * (blended * (sum16.x * (factor * (value9.x - product9 * power.x) + product13)));
    float sum19 = product14 * factor1 + value10
        * (blended * (sum16.y * (factor * (value9.y - product10 * power.y) + product14)));
    float sum20 = product15 * factor1 + value10
        * (blended * (sum16.z * (factor * (value9.z - product11 * power.z) + product15)));
    float3 product22 = pow(emissionMapSample.xyz, g_gammaCorrection.x) * g_deferredMult;
    float4 phaseMapSample = tex2D(phaseMapSampler, input.texcoord0);
    bool condition2 = phaseMapSample.x != 0.0;
    float sum26 = sin((g_time.x * speed + phaseMapSample.x) * waveLen * 1.5707963) + 1.0;
    float3 product23 = (condition2 ? pow(sum26 * (1.0 - g_offsetBlack) * 0.5 + g_offsetBlack, trunc(g_contrast))
        : g_zeroPhaseLum) * product22 * g_tint.xyz;
    float sum27 = diffuseMapSample.w * (1.0 - pow(min(sum1, 1.0), 1.5)) * g_alpha + emissionMapSample.w * g_alpha
        * g_alpha;

    if (AlphaTestEnable)
    {
        if (max(emissionMapSample.w, normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (CloudsShadowMode != 0)
    {
        float2 transformed2 = mul(float4(input.texcoord4, 1.0), g_cloudsShadowProjMat0).xy;
        float vectorLength = length(input.texcoord4 - g_cameraPos.xyz);
        float product3 = vectorLength
            * (length(float3(g_cloudsShadowProjMat0[0].x, g_cloudsShadowProjMat0[1].x, g_cloudsShadowProjMat0[2].x))
            * fxo_size_g_cloudsShadowMap0(0u).x / g_viewPort.w);
        float product5 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
            float4(transformed2, 0.0, max(log2(product3 * g_cameraPos.w * 10.0), 0.0))).w * g_cloudsShadowParams.x;
        float product4, value5;
        float2 transformed3;

        if (CloudsShadowMode == 2)
        {
            transformed3 = mul(float4(input.texcoord4, 1.0), g_cloudsShadowProjMat1).xy;

            float vectorLength1 = length(float3(g_cloudsShadowProjMat1[0].x, g_cloudsShadowProjMat1[1].x,
                g_cloudsShadowProjMat1[2].x));

            product4 = vectorLength * (vectorLength1 * fxo_size_g_cloudsShadowMap1(0u).x / g_viewPort.w)
                * g_cameraPos.w * 10.0;
        }
        else
        {
            value5 = saturate(product5);
        }

        if (CloudsShadowMode == 2)
        {
            value5 = saturate(product5
                + tex2Dlod(g_cloudsShadowMap1SmlSampler, float4(transformed3, 0.0, max(log2(product4), 0.0))).w
                * g_cloudsShadowParams.y);
        }

        float value14 = min(value4, 1.0 - value5);

        if (0.0 < value14)
        {
            float3 product24 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction3 = normalize(direction - g_sunLight.m_dir);
            float factor4 = saturate(dot(direction1, -g_sunLight.m_dir));
            float factor5 = saturate(dot(direction1, direction3));
            float dotProduct3 = dot(-g_sunLight.m_dir, direction3);
            float sum28 = sum15 * sum15 + max(0.3 - abs(value1.y) * 1.3, 0.0);
            float value15 = max(sum28, 0.01597927);
            float value16 = min(value15 * value15, 1.0);
            float product25 = value16 * value16;
            float sum29 = (factor5 * product25 - factor5) * factor5 + 1.0;
            float ratio2 = product25 / (sum29 * sum29 * 3.1415925);
            float product26 = value16 * 0.5;
            float sum30 = 1.0 - value16 * 0.5;
            float ratio3 = 0.25 / ((abs(dotProduct1) * sum30 + product26) * (factor4 * sum30 + product26) + 1.1755e-38);
            float3 sum31 = (1.0 - power1 * sum16) * exp2(dotProduct3 * (dotProduct3 * -5.55473 - 6.98316)) + power1
                * sum16;
            float sum32 = sum28 * (dotProduct3 * dotProduct3) * 2.5 - 1.0;
            float product27 = factor4 * (factor4 * -5.55473 - 6.98316);
            float value17 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
            float product28 = (1.0 - value7) * ((sum32 * exp2(product27) + 1.0) * (sum32 * value17 + 1.0) * 0.3183099);
            float3 product29 = product24
                * (power * (factor4 * product28) + factor4 * (value10 * (ratio2 * ratio3) * sum31)) * value14;

            sum18 += product29.x;
            sum19 += product29.y;
            sum20 += product29.z;
        }
    }
    else
    {
        float value6 = min(value4, 1.0);

        if (0.0 < value6)
        {
            float3 product16 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction2 = normalize(direction - g_sunLight.m_dir);
            float factor2 = saturate(dot(direction1, -g_sunLight.m_dir));
            float factor3 = saturate(dot(direction1, direction2));
            float dotProduct2 = dot(-g_sunLight.m_dir, direction2);
            float sum21 = sum15 * sum15 + max(0.3 - abs(value1.y) * 1.3, 0.0);
            float value11 = max(sum21, 0.01597927);
            float value12 = min(value11 * value11, 1.0);
            float product17 = value12 * value12;
            float sum22 = (factor3 * product17 - factor3) * factor3 + 1.0;
            float ratio = product17 / (sum22 * sum22 * 3.1415925);
            float product18 = value12 * 0.5;
            float sum23 = 1.0 - value12 * 0.5;
            float ratio1 = 0.25 / ((abs(dotProduct1) * sum23 + product18) * (factor2 * sum23 + product18) + 1.1755e-38);
            float3 sum24 = (1.0 - power1 * sum16) * exp2(dotProduct2 * (dotProduct2 * -5.55473 - 6.98316)) + power1
                * sum16;
            float sum25 = sum21 * (dotProduct2 * dotProduct2) * 2.5 - 1.0;
            float product19 = factor2 * (factor2 * -5.55473 - 6.98316);
            float value13 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
            float product20 = (1.0 - value7) * ((sum25 * exp2(product19) + 1.0) * (sum25 * value13 + 1.0) * 0.3183099);
            float3 product21 = product16
                * (power * (factor2 * product20) + factor2 * (value10 * (ratio * ratio1) * sum24)) * value6;

            sum18 += product21.x;
            sum19 += product21.y;
            sum20 += product21.z;
        }
    }

    output.sv_target0 = float4(product23.x + (sum18 * input.texcoord5.w + input.texcoord5.x), product23.y
        + (sum19 * input.texcoord5.w + input.texcoord5.y), product23.z
        + (sum20 * input.texcoord5.w + input.texcoord5.z), saturate(sum27));

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform int CloudsShadowMode)
{
    PS_OUTPUT output;
    float4 emissionMapSample = tex2D(emissionMapSampler, input.texcoord0);
    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float3 sum2 = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0)) * input.texcoord1
        + (sum * input.texcoord2 + sum1 * input.texcoord3);
    float value = rsqrt(dot(sum2, sum2));
    float3 direction = normalize(sum2);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float3 value1 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float3 diffuseMapXyz;

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 sum3 = diffuseMapSample.xyz - 0.5;

        diffuseMapXyz = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum3 + 0.5, diffuseMapSample.xyz, min(abs(sum3 * 2.0), 1.0)),
            g_albedoParams.params.x);
    }
    else
    {
        diffuseMapXyz = diffuseMapSample.xyz;
    }

    float3 power = pow(diffuseMapXyz, g_gammaCorrection.x);
    float power1 = pow(value1.z, g_gammaCorrection.x);
    float value4;

    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value2 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value3 = condition1 ? transformed1 : transformed;
        float2 sum4 = floor(abs(value2.w)) * g_asmParams.xy * value3.xy + value2.xy;
        float sum5 = value2.z + value3.z;
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4, sum5);
        float3 sum6 = g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum4.xyx;
        float product = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.xy, sum5)
            * 0.110858;
        float3 sum7 = g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum4.xyy;
        float sum8 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.xy, sum5)
            * 0.110858 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.zy,
            sum5) * 0.110858 + (asmDepthAtlasTextureSample * 0.120892 + product));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.xz, sum5);
        float3 sum9 = g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum4.xyx;
        float sum10 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.zy, sum5)
            * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.xy, sum5)
            * 0.11105 + (asmDepthAtlasTextureSample1 * 0.110858 + sum8));
        float sum11 = sum4.y - g_asmParams.y * 0.84;

        value4 = condition ? g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(sum9.x, sum11), sum5) * 0.11105
            + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum9.z, sum11),
            sum5) * 0.11105 + sum10) : 1.0;
    }
    else
    {
        value4 = 1.0;
    }

    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord4);
    float dotProduct = dot(-direction1, direction);
    float3 sum12 = direction * -(dotProduct * 2.0) - direction1;
    float dotProduct1 = dot(direction1, direction);
    float sum13 = 1.0 - value1.y * value1.y;
    float value7 = min(power1 * power1 * 3.2, 1.0);
    float3 sum14 = value7 * (power / (max(power.x, max(power.z, power.y)) + 0.004) - 1.0) + 1.0;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum13, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power1);
    float product4 = sum13 * sum13;
    float4 product5 = direction.yzzx * direction.xyzz;
    float3 product6 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);
    float product7 = value1.x
        * max(product6.x + dot(g_sh9[3], product5) + (dot(g_sh9[0].wyz, direction) + g_sh9[0].x), 0.0001);
    float product8 = value1.x
        * max(product6.y + dot(g_sh9[4], product5) + (dot(g_sh9[1].wyz, direction) + g_sh9[1].x), 0.0001);
    float product9 = value1.x
        * max(product6.z + dot(g_sh9[5], product5) + (dot(g_sh9[2].wyz, direction) + g_sh9[2].x), 0.0001);
    float sum15 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float value8 = max(product4 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(value1.y * 1.35) * (sum12 - sum2 * value)
        + direction, sum15 * value8);
    float3 value9 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz) * 0.125
        : pMREMSample.xyz;
    float product10 = product4 * product4;
    float factor = saturate(value1.x + (pow(value1.x + abs(dotProduct1), exp2(product10 * -16.0 - 1.0)) - 1.0));
    float product11 = power.x * product7;
    float product12 = power.y * product8;
    float product13 = power.z * product9;
    float factor1 = saturate(envBRDFLutSample.z - value7);
    float value10 = min(power1 * 50.0, 1.0);
    float sum16 = product11 * factor1 + blended * (sum14.x * (factor * (value9.x - product7 * power.x) + product11))
        * value10;
    float sum17 = product12 * factor1 + blended * (sum14.y * (factor * (value9.y - product8 * power.y) + product12))
        * value10;
    float sum18 = product13 * factor1 + blended * (sum14.z * (factor * (value9.z - product9 * power.z) + product13))
        * value10;
    float3 product20 = pow(emissionMapSample.xyz, g_gammaCorrection.x) * g_deferredMult;
    float4 phaseMapSample = tex2D(phaseMapSampler, input.texcoord0);
    bool condition2 = phaseMapSample.x != 0.0;
    float sum24 = sin((g_time.x * speed + phaseMapSample.x) * waveLen * 1.5707963) + 1.0;
    float3 product21 = product20
        * (condition2 ? pow(sum24 * (1.0 - g_offsetBlack) * 0.5 + g_offsetBlack, trunc(g_contrast)) : g_zeroPhaseLum)
        * g_tint.xyz;
    float sum25 = diffuseMapSample.w * g_alpha + emissionMapSample.w * g_alpha * g_alpha;

    if (AlphaTestEnable)
    {
        if (max(emissionMapSample.w, normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (CloudsShadowMode != 0)
    {
        float2 transformed2 = mul(float4(input.texcoord4, 1.0), g_cloudsShadowProjMat0).xy;
        float vectorLength = length(input.texcoord4 - g_cameraPos.xyz);
        float product1 = vectorLength
            * (length(float3(g_cloudsShadowProjMat0[0].x, g_cloudsShadowProjMat0[1].x, g_cloudsShadowProjMat0[2].x))
            * fxo_size_g_cloudsShadowMap0(0u).x / g_viewPort.w);
        float product3 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
            float4(transformed2, 0.0, max(log2(product1 * g_cameraPos.w * 10.0), 0.0))).w * g_cloudsShadowParams.x;
        float product2, value5;
        float2 transformed3;

        if (CloudsShadowMode == 2)
        {
            transformed3 = mul(float4(input.texcoord4, 1.0), g_cloudsShadowProjMat1).xy;

            float vectorLength1 = length(float3(g_cloudsShadowProjMat1[0].x, g_cloudsShadowProjMat1[1].x,
                g_cloudsShadowProjMat1[2].x));

            product2 = vectorLength * (vectorLength1 * fxo_size_g_cloudsShadowMap1(0u).x / g_viewPort.w)
                * g_cameraPos.w * 10.0;
        }
        else
        {
            value5 = saturate(product3);
        }

        if (CloudsShadowMode == 2)
        {
            value5 = saturate(product3
                + tex2Dlod(g_cloudsShadowMap1SmlSampler, float4(transformed3, 0.0, max(log2(product2), 0.0))).w
                * g_cloudsShadowParams.y);
        }

        float value14 = min(value4, 1.0 - value5);

        if (0.0 < value14)
        {
            float3 product22 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction3 = normalize(direction1 - g_sunLight.m_dir);
            float factor4 = saturate(dot(direction, -g_sunLight.m_dir));
            float factor5 = saturate(dot(direction, direction3));
            float dotProduct3 = dot(-g_sunLight.m_dir, direction3);
            float sum26 = sum13 * sum13 + max(0.3 - abs(value1.y) * 1.3, 0.0);
            float value15 = max(sum26, 0.01597927);
            float value16 = min(value15 * value15, 1.0);
            float product23 = value16 * value16;
            float sum27 = (factor5 * product23 - factor5) * factor5 + 1.0;
            float ratio2 = product23 / (sum27 * sum27 * 3.1415925);
            float product24 = value16 * 0.5;
            float sum28 = 1.0 - value16 * 0.5;
            float ratio3 = 0.25 / ((abs(dotProduct1) * sum28 + product24) * (factor4 * sum28 + product24) + 1.1755e-38);
            float3 sum29 = (1.0 - power1 * sum14) * exp2(dotProduct3 * (dotProduct3 * -5.55473 - 6.98316)) + power1
                * sum14;
            float sum30 = sum26 * (dotProduct3 * dotProduct3) * 2.5 - 1.0;
            float product25 = factor4 * (factor4 * -5.55473 - 6.98316);
            float value17 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
            float product26 = (1.0 - value7) * ((sum30 * exp2(product25) + 1.0) * (sum30 * value17 + 1.0) * 0.3183099);
            float3 product27 = product22
                * (power * (factor4 * product26) + factor4 * (value10 * (ratio2 * ratio3) * sum29)) * value14;

            sum16 += product27.x;
            sum17 += product27.y;
            sum18 += product27.z;
        }
    }
    else
    {
        float value6 = min(value4, 1.0);

        if (0.0 < value6)
        {
            float3 product14 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction2 = normalize(direction1 - g_sunLight.m_dir);
            float factor2 = saturate(dot(direction, -g_sunLight.m_dir));
            float factor3 = saturate(dot(direction, direction2));
            float dotProduct2 = dot(-g_sunLight.m_dir, direction2);
            float sum19 = sum13 * sum13 + max(0.3 - abs(value1.y) * 1.3, 0.0);
            float value11 = max(sum19, 0.01597927);
            float value12 = min(value11 * value11, 1.0);
            float product15 = value12 * value12;
            float sum20 = (factor3 * product15 - factor3) * factor3 + 1.0;
            float ratio = product15 / (sum20 * sum20 * 3.1415925);
            float product16 = value12 * 0.5;
            float sum21 = 1.0 - value12 * 0.5;
            float ratio1 = 0.25 / ((abs(dotProduct1) * sum21 + product16) * (factor2 * sum21 + product16) + 1.1755e-38);
            float3 sum22 = (1.0 - power1 * sum14) * exp2(dotProduct2 * (dotProduct2 * -5.55473 - 6.98316)) + power1
                * sum14;
            float sum23 = sum19 * (dotProduct2 * dotProduct2) * 2.5 - 1.0;
            float product17 = factor2 * (factor2 * -5.55473 - 6.98316);
            float value13 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
            float product18 = (1.0 - value7) * ((sum23 * exp2(product17) + 1.0) * (sum23 * value13 + 1.0) * 0.3183099);
            float3 product19 = product14
                * (power * (factor2 * product18) + factor2 * (value10 * (ratio * ratio1) * sum22)) * value6;

            sum16 += product19.x;
            sum17 += product19.y;
            sum18 += product19.z;
        }
    }

    output.sv_target0 = float4(product21.x + (sum16 * input.texcoord5.w + input.texcoord5.x), product21.y
        + (sum17 * input.texcoord5.w + input.texcoord5.y), product21.z
        + (sum18 * input.texcoord5.w + input.texcoord5.z), saturate(sum25));

    return output;
}

VS_OUTPUT_2 fxo_entry5(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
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
    output.texcoord0 = input.texcoord0;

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

PS_OUTPUT fxo_entry6(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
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
        float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);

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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique MainTransparentTechnique0 < int renderType = 0; int channelType = 5; bool skinned = false; bool instanced = false; int layer = 0; bool dualUV = false; >
{
    pass Under_water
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
            DepthFunc = LESS;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 8;
            StencilMask = 8;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3(alphaTestEnable, g_cloudsShadowMode);
    }
    pass ZPass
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_cloudsShadowMode);
    }
    pass Above_water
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_cloudsShadowMode);
    }
}

technique MainTransparentTechnique1 < int renderType = 0; int channelType = 5; bool skinned = false; bool instanced = false; int layer = 1; bool dualUV = false; >
{
    pass Under_water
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
            DepthFunc = LESS;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 8;
            StencilMask = 8;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3(alphaTestEnable, g_cloudsShadowMode);
    }
    pass ZPass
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_cloudsShadowMode);
    }
    pass Above_water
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_cloudsShadowMode);
    }
}

technique SecondaryTransparentTechnique2 < int renderType = 0; int channelType = 5; bool skinned = false; bool instanced = false; int layer = 2; bool dualUV = false; >
{
    pass ZPass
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_cloudsShadowMode);
    }
    pass Above_water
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_cloudsShadowMode);
    }
}

technique SecondaryTransparentTechnique3 < int renderType = 0; int channelType = 5; bool skinned = false; bool instanced = false; int layer = 3; bool dualUV = false; >
{
    pass ZPass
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_cloudsShadowMode);
    }
    pass Above_water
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_cloudsShadowMode);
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
        PixelShader = compile ps_4_0 fxo_entry6(alphaTestEnable, g_shadowAlgo);
    }
}

