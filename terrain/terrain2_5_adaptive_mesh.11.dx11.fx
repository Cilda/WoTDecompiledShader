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

struct TerrainDataVS
{
    float4 terrainBounds;
    float4 terrainBoundsSlopeOffset;
    float4 texLodDists;
};

struct TerrainBorder
{
    float4 scale;
    float4 offset;
};

struct BlockDataVS
{
    float4x4 worldMatrix;
    float4 normalBlendBorderSize;
    float4 shadowSize;
};

struct BlockDataPS
{
    float4 layerIndex;
    float4 layerMask;
    float4 layerUProjection[4];
    float4 layerVProjection[4];
    float4 tileColor[4];
    float4 tileMacroColor[4];
    float4 blendMacroInfluence[4];
    float4 microDisplacement[4];
    float4 macroDisplacement[4];
};

struct CascadeDesc
{
    float4 bound;
    float4 tileScale;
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
bool g_hasHoles;
float3 g_cameraTarget;
float g_terrainScale;
TerrainDataVS g_terrainDataVS;
float4 g_tileBorderSize;
TerrainBorder g_terrainBorder;
BlockDataVS g_blockDataVS;
BlockDataPS g_blockDataPS[2];
float g_blockResolution;
float g_blockAtlasIdx;
float4 g_blockLodParams;
float g_lodBias;
float4 g_albedoGlossAvg;
float4 g_albedoGlossMacroAvg;
float g_tessDistanceRcp = 0.016666668;
float g_tessScreenSize = 5.0;
float g_tessFactorMax = 32.0;
float g_tessDisplaceDist = 1.0;
bool g_tessZoomMode;
float g_tessDistZoomDependency;
float4x4 g_tessFrustum;
float4 g_fakeShadowsParams = float4(0.5, 0.15, 1.0, 0.0);
float g_cascadeTransitionRange;
bool g_dxt1FormatGlobalAM;
CascadeDesc g_cascadeDesc[2];
int g_cascadesCount;
float4 g_cascadeTMSize = float4(1024.0, 1024.0, 0.0, 0.0);
float4 g_outlandTileBorderSize;
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection bool g_vtUseSlowAndFastCaches = true : [false, true];
selection bool g_vtSingleIndirectionTex = false : [false, true];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_isWireframe = false : [true, false];
selection int g_anisotropy = 8 : [1, 2, 4, 8];
selection int g_tilesAnisotropy = 8 : [1, 2, 4, 8];
selection uint g_cascadesMipBias = 0 : [0, 1, 2];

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
Texture2D g_normalMap;
Texture2D g_holesMap;
Texture2D g_blendMap0;
Texture2D g_blendMap1;
Texture2D g_blendMap2;
Texture2D g_blendMap3;
Texture2D g_globalAlbedoMap;
Texture2D g_globalOverlayMap;
Texture2DArray g_albedoHeightArray;
Texture2DArray g_normalGlossArray;
Texture2DArray g_albedoHeightMacroArray;
Texture2DArray g_normalGlossMacroArray;
Texture2D g_shadowMap;
Texture2D g_cascadeHM0;
Texture2D g_cascadeHM1;
Texture2D g_cascadeNM0;
Texture2D g_cascadeNM1;
Texture2D g_cascadeTM0;
Texture2D g_cascadeTM1;
Texture2DArray g_outlandTileSet;

#define FXO_MAXANISOTROPY(x0) (x0 == 1) ? 1 : (x0 == 6) ? 2 : (x0 == 7) ? 4 : (x0 == 8) ? 8 : 16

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
SamplerState SS_OUTLAND_TILES_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (int(g_cascadesMipBias) == 0) ? 0.0 : (int(g_cascadesMipBias) == 1) ? -1.0 : -2.0;
};
SamplerState g_vtAtlasSampler_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
};
sampler atlasIndirectHMSampler = sampler_state
{
    Texture = g_atlasIndirectHM;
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

sampler cascadeHM0Sampler = sampler_state
{
    Texture = g_cascadeHM0;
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

sampler cascadeHM1Sampler = sampler_state
{
    Texture = g_cascadeHM1;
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

sampler cascadeNM0Sampler = sampler_state
{
    Texture = g_cascadeNM0;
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

sampler cascadeNM1Sampler = sampler_state
{
    Texture = g_cascadeNM1;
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

sampler cascadeTM0Sampler = sampler_state
{
    Texture = g_cascadeTM0;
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

sampler cascadeTM1Sampler = sampler_state
{
    Texture = g_cascadeTM1;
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

sampler g_vtAtlasSampler = sampler_state
{
    Texture = g_vtAtlas0Texture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
    };
};

sampler g_vtAtlasSamplerShiftSampler = sampler_state
{
    Texture = g_vtAtlas0Texture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
    };
};

sampler g_vtFrustum0IndirectionTextureSampler = sampler_state
{
    Texture = g_vtFrustum0IndirectionTexture;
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
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 texcoord0 : TEXCOORD0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    bool condition = 0 < g_cascadesCount;
    float2 value1 = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value2 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product = value2.y * (value1.y * (value2.x * value1.x));
    bool condition1 = condition && product * product == 0.0;
    int value3 = condition1 ? 1 : 0;
    bool condition2 = value3 < g_cascadesCount && condition1;
    float2 value4 = max(sum1 - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value5 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product1 = value5.y * (value4.y * (value4.x * value5.x));
    float4 value6 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    float cascadeHM0X;

    if (!((condition2 ? (product1 * product1 == 0.0 ? 2 : 1) : value3) != 0))
    {
        float2 ratio = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }

    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_viewProjMat);
    float4 factor = saturate((sum1.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value7 = max(factor.yw, factor.xz);
    float value8 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - cascadeHM0X * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value7.y, value7.x) : 0.0;
    float sum3 = cascadeHM0X - g_fogParams.m_centerPosition.y;
    float2 sum2 = sum1 - g_fogParams.m_centerPosition.xz;
    float dotProduct = dot(float3(sum2.x, sum3, sum2.y), float3(sum2.x, sum3, sum2.y));
    float value9 = rsqrt(dotProduct);
    float product2 = (0.001 < abs(sum3) ? sum3 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value9 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0),
        1.0, value8);
    float4 value10 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value11 = max(sum1 - value10.xy, 0.0);
    float2 value12 = max(value10.zw - sum1, 0.0);
    float product3 = value12.y * (value11.y * (value12.x * value11.x));

    output.sv_position0 = float4(transformed.xy, product3 * product3 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord4 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    bool condition = 0 < g_cascadesCount;
    float2 value = max(input.texcoord0.xz - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value1 = max(g_cascadeDesc[0].bound.zw - input.texcoord0.xz, 0.0);
    float product = value1.y * (value.y * (value1.x * value.x));
    bool condition1 = condition && product * product == 0.0;
    int value2 = condition1 ? 1 : 0;
    bool condition2 = value2 < g_cascadesCount && condition1;
    float2 value3 = max(input.texcoord0.xz - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value4 = max(g_cascadeDesc[1].bound.zw - input.texcoord0.xz, 0.0);
    float product1 = value4.y * (value3.y * (value3.x * value4.x));
    float4 value5 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    uint value6 = condition2 ? (product1 * product1 == 0.0 ? 2u : 1u) : uint(value2);
    bool condition3 = value6 != 0u;
    float cascadeNM0X, value7;
    float2 sum;

    if (!condition3)
    {
        float2 ratio = (input.texcoord0.xz - value5.xy) / (value5.zw - value5.xy);
        float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, 1.0 - ratio.y));

        sum = cascadeNM0Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM0Sample.x;
        value7 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }
    else
    {
        float2 ratio1 = (input.texcoord0.xz - value5.xy) / (value5.zw - value5.xy);
        float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio1.x, 1.0 - ratio1.y));

        sum = cascadeNM1Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM1Sample.x;
        value7 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }

    float value23, value25, value22, value24;
    int value29, value26, value27, value28;

    if (!condition3)
    {
        float2 ratio2 = (input.texcoord0.xz - value5.xy) / (value5.zw - value5.xy);
        float sum1 = 1.0 - ratio2.y;
        float product2 = ratio2.x * g_cascadeTMSize.x;
        float product3 = sum1 * g_cascadeTMSize.y;
        float2 ratio3 = 1.0 / g_cascadeTMSize.xy;
        float value8 = floor(product2);
        float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
            float4(float2(ratio3.x * (value8 + 0.5), ratio3.y * (floor(product3) + 0.5)), 0.0, 0.0));
        float2 product4 = ratio3.x * (floor(ratio2.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product5 = ratio3.y * (floor(sum1 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product4.x, product5.x), 0.0, 0.0));
        float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product4.y, product5.y), 0.0, 0.0));
        float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product4.x, product5.y), 0.0, 0.0));
        float value9 = floor(cascadeTM0Sample.x * 255.9961);
        float value10 = floor(cascadeTM0Sample1.x * 255.9961);
        float value11 = floor(cascadeTM0Sample2.x * 255.9961);
        float value12 = floor(cascadeTM0Sample3.x * 255.9961);
        float sum2 = cascadeTM0Sample.x * 65535.0 - value9 * 256.0;
        float sum3 = cascadeTM0Sample1.x * 65535.0 - value10 * 256.0;
        float sum4 = cascadeTM0Sample2.x * 65535.0 - value11 * 256.0;
        float sum5 = cascadeTM0Sample3.x * 65535.0 - value12 * 256.0;
        float value13 = frac(product2);
        float value14 = frac(product3);
        float sum6 = 1.0 - value14;
        float sum7 = 1.0 - value13;

        value23 = value10 * 0.003921569 * (value13 * sum6);
        value29 = int(sum5 - floor(sum5 * 0.0625) * 16.0);
        value25 = value12 * 0.003921569 * (value14 * value13);
        value22 = value9 * 0.003921569 * (sum6 * sum7);
        value26 = int(sum2 - floor(sum2 * 0.0625) * 16.0);
        value27 = int(sum3 - floor(sum3 * 0.0625) * 16.0);
        value28 = int(sum4 - floor(sum4 * 0.0625) * 16.0);
        value24 = value11 * 0.003921569 * (value14 * sum7);
    }
    else
    {
        float2 ratio4 = (input.texcoord0.xz - value5.xy) / (value5.zw - value5.xy);
        float sum8 = 1.0 - ratio4.y;
        float product6 = ratio4.x * g_cascadeTMSize.x;
        float product7 = sum8 * g_cascadeTMSize.y;
        float2 ratio5 = 1.0 / g_cascadeTMSize.xy;
        float value15 = floor(product6);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio5.x * (value15 + 0.5), ratio5.y * (floor(product7) + 0.5)), 0.0, 0.0));
        float2 product8 = ratio5.x * (floor(ratio4.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product9 = ratio5.y * (floor(sum8 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product8.x, product9.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product8.y, product9.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product8.x, product9.y), 0.0, 0.0));
        float value16 = floor(cascadeTM1Sample.x * 255.9961);
        float value17 = floor(cascadeTM1Sample1.x * 255.9961);
        float value18 = floor(cascadeTM1Sample2.x * 255.9961);
        float value19 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum9 = cascadeTM1Sample.x * 65535.0 - value16 * 256.0;
        float sum10 = cascadeTM1Sample1.x * 65535.0 - value17 * 256.0;
        float sum11 = cascadeTM1Sample2.x * 65535.0 - value18 * 256.0;
        float sum12 = cascadeTM1Sample3.x * 65535.0 - value19 * 256.0;
        float value20 = frac(product6);
        float value21 = frac(product7);
        float sum13 = 1.0 - value21;
        float sum14 = 1.0 - value20;

        value23 = value17 * 0.003921569 * (value20 * sum13);
        value29 = int(sum12 - floor(sum12 * 0.0625) * 16.0);
        value25 = value19 * 0.003921569 * (value21 * value20);
        value22 = value16 * 0.003921569 * (sum13 * sum14);
        value26 = int(sum9 - floor(sum9 * 0.0625) * 16.0);
        value27 = int(sum10 - floor(sum10 * 0.0625) * 16.0);
        value28 = int(sum11 - floor(sum11 * 0.0625) * 16.0);
        value24 = value18 * 0.003921569 * (value21 * sum14);
    }

    float2 tileScale = g_cascadeDesc[value6].tileScale.xy;
    float sum15 = g_outlandTileBorderSize.z * frac((input.texcoord0.x - value5.x) / tileScale.x)
        + g_outlandTileBorderSize.x;
    float sum16 = g_outlandTileBorderSize.w * frac((value5.w - input.texcoord0.z) / tileScale.y)
        + g_outlandTileBorderSize.y;
    float4 outlandTileSetSample = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value26)));
    float product10 = max(outlandTileSetSample.w, 0.003921569) * value22;
    float4 outlandTileSetSample1 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value27)));
    float product11 = max(outlandTileSetSample1.w, 0.003921569) * value23;
    float4 outlandTileSetSample2 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value28)));
    float product12 = max(outlandTileSetSample2.w, 0.003921569) * value24;
    float4 outlandTileSetSample3 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value29)));
    float product13 = max(outlandTileSetSample3.w, 0.003921569) * value25;
    float dotProduct = dot(float4(product10, product11, product12, product13), float4(1.0, 1.0, 1.0, 1.0));
    float ratio6 = product10 / dotProduct;
    float3 sum17 = outlandTileSetSample3.xyz * (product13 / dotProduct)
        + (outlandTileSetSample2.xyz * (product12 / dotProduct)
        + (outlandTileSetSample.xyz * ratio6 + product11 / dotProduct * outlandTileSetSample1.xyz));
    float3 product14 = cascadeNM0X
        * (saturate(dot(-g_sunLight.m_dir.xzy, float3(sum.yx, value7))) * g_sunLight.m_color.xyz);
    float sum18 = sum17.x * (product14.x + max(dot(g_sh9[0].wzyx, float4(sum.yx, value7, 1.0)), 0.0001))
        * input.texcoord4.w + input.texcoord4.x;
    float sum19 = sum17.y * (product14.y + max(dot(g_sh9[1].wzyx, float4(sum.yx, value7, 1.0)), 0.0001))
        * input.texcoord4.w + input.texcoord4.y;
    float sum20 = sum17.z * (product14.z + max(dot(g_sh9[2].wzyx, float4(sum.yx, value7, 1.0)), 0.0001))
        * input.texcoord4.w + input.texcoord4.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum20 + (sum19 + sum18)) * g_pyrometerParams.xyz
        : float3(sum18, sum19, sum20), 1.0);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    bool condition = 0 < g_cascadesCount;
    float2 value1 = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value2 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product = value2.y * (value1.y * (value2.x * value1.x));
    bool condition1 = condition && product * product == 0.0;
    int value3 = condition1 ? 1 : 0;
    bool condition2 = value3 < g_cascadesCount && condition1;
    float2 sum2 = sum1 - g_cascadeDesc[1].bound.xy;
    float2 value4 = max(sum2, 0.0);
    float2 value5 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product1 = value5.y * (value4.y * (value5.x * value4.x));
    float4 value6 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    int value7 = condition2 ? (product1 * product1 == 0.0 ? 2 : 1) : value3;
    float cascadeHM0X;

    if (value7 == 0)
    {
        float2 ratio = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }

    float2 sum3 = value6.zw - value6.xy;
    float product2 = min(sum3.y, sum3.x) * 0.1;
    float2 value8 = min(condition2 ? value5 : condition ? value2 : 0.0, condition2 ? value4 : condition ? value1 : 0.0);
    float product3 = (1.0 - min(min(value8.y, value8.x) / product2, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);

    if (value7 + 1 < g_cascadesCount && 0.0 < product3)
    {
        float2 ratio2 = sum2 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);

        cascadeHM0X = lerp(cascadeHM0X,
            tex2Dlod(cascadeHM1Sampler, float4(float2(ratio2.x, 1.0 - ratio2.y), 0.0, 0.0)).x, product3);
    }

    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_viewProjMat);
    float4 factor = saturate((sum1.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value9 = max(factor.yw, factor.xz);
    float value10 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - cascadeHM0X * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value9.y, value9.x) : 0.0;
    float sum5 = cascadeHM0X - g_fogParams.m_centerPosition.y;
    float2 sum4 = sum1 - g_fogParams.m_centerPosition.xz;
    float dotProduct = dot(float3(sum4.x, sum5, sum4.y), float3(sum4.x, sum5, sum4.y));
    float value11 = rsqrt(dotProduct);
    float product4 = (0.001 < abs(sum5) ? sum5 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio3 = (1.0 - exp2(-product4)) * g_fogParamsView.x / product4;
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value11 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio3)), 1.0),
        1.0, value10);
    float4 value12 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value13 = max(sum1 - value12.xy, 0.0);
    float2 value14 = max(value12.zw - sum1, 0.0);
    float product5 = value14.y * (value13.y * (value14.x * value13.x));

    output.sv_position0 = float4(transformed.xy, product5 * product5 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord4 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 sum = input.texcoord0.xz - g_cascadeDesc[0].bound.xy;
    float2 sum1 = g_cascadeDesc[0].bound.zw - input.texcoord0.xz;
    float2 sum2 = g_cascadeDesc[0].bound.zw - g_cascadeDesc[0].bound.xy;
    float2 ratio = sum / sum2;
    float sum3 = 1.0 - ratio.y;
    float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, sum3));
    float2 sum4 = cascadeNM0Sample.yw * 2.0 - 1.0;
    float value = sqrt(1.0 - min(dot(sum4.yx, sum4.yx), 1.0));
    float product = ratio.x * g_cascadeTMSize.x;
    float product1 = sum3 * g_cascadeTMSize.y;
    float2 ratio1 = 1.0 / g_cascadeTMSize.xy;
    float value1 = floor(product);
    float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
        float4(float2(ratio1.x * (value1 + 0.5), ratio1.y * (floor(product1) + 0.5)), 0.0, 0.0));
    float2 product2 = ratio1.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
    float2 product3 = ratio1.y * (floor(sum3 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
    float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product2.x, product3.x), 0.0, 0.0));
    float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product2.y, product3.y), 0.0, 0.0));
    float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product2.x, product3.y), 0.0, 0.0));
    float value2 = floor(cascadeTM0Sample.x * 255.9961);
    float value3 = floor(cascadeTM0Sample1.x * 255.9961);
    float value4 = floor(cascadeTM0Sample2.x * 255.9961);
    float value5 = floor(cascadeTM0Sample3.x * 255.9961);
    float sum5 = cascadeTM0Sample.x * 65535.0 - value2 * 256.0;
    float sum6 = cascadeTM0Sample1.x * 65535.0 - value3 * 256.0;
    float sum7 = cascadeTM0Sample2.x * 65535.0 - value4 * 256.0;
    float sum8 = cascadeTM0Sample3.x * 65535.0 - value5 * 256.0;
    float value6 = frac(product);
    float value7 = frac(product1);
    float sum9 = 1.0 - value7;
    float sum10 = 1.0 - value6;
    float sum11 = g_outlandTileBorderSize.z * frac(sum.x / g_cascadeDesc[0].tileScale.x) + g_outlandTileBorderSize.x;
    float sum12 = g_outlandTileBorderSize.w * frac(sum1.y / g_cascadeDesc[0].tileScale.y) + g_outlandTileBorderSize.y;
    float4 outlandTileSetSample = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum5 - floor(sum5 * 0.0625) * 16.0)));
    float product4 = max(outlandTileSetSample.w, 0.003921569) * (value2 * 0.003921569 * (sum9 * sum10));
    float4 outlandTileSetSample1 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum6 - floor(sum6 * 0.0625) * 16.0)));
    float product5 = max(outlandTileSetSample1.w, 0.003921569) * (value3 * 0.003921569 * (value6 * sum9));
    float4 outlandTileSetSample2 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum7 - floor(sum7 * 0.0625) * 16.0)));
    float product6 = max(outlandTileSetSample2.w, 0.003921569) * (value4 * 0.003921569 * (value7 * sum10));
    float4 outlandTileSetSample3 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum8 - floor(sum8 * 0.0625) * 16.0)));
    float product7 = max(outlandTileSetSample3.w, 0.003921569) * (value5 * 0.003921569 * (value7 * value6));
    float dotProduct = dot(float4(product4, product5, product6, product7), float4(1.0, 1.0, 1.0, 1.0));
    float ratio2 = product4 / dotProduct;
    float3 sum13 = outlandTileSetSample3.xyz * (product7 / dotProduct)
        + (outlandTileSetSample2.xyz * (product6 / dotProduct)
        + (outlandTileSetSample.xyz * ratio2 + product5 / dotProduct * outlandTileSetSample1.xyz));
    float product8 = min(sum2.y, sum2.x) * 0.1;
    float2 value8 = min(max(sum, 0.0), max(sum1, 0.0));
    float product9 = (1.0 - min(min(value8.y, value8.x) / product8, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float cascadeNM0X;
    float3 value16;

    if (1 < g_cascadesCount && 0.0 < product9)
    {
        float2 sum14 = input.texcoord0.xz - g_cascadeDesc[1].bound.xy;
        float2 ratio3 = sum14 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);
        float sum15 = 1.0 - ratio3.y;
        float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio3.x, sum15));
        float2 sum16 = cascadeNM1Sample.yw * 2.0 - 1.0;
        float product10 = ratio3.x * g_cascadeTMSize.x;
        float product11 = sum15 * g_cascadeTMSize.y;
        float value9 = floor(product10);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio1.x * (value9 + 0.5), ratio1.y * (floor(product11) + 0.5)), 0.0, 0.0));
        float2 product12 = ratio1.x * (floor(ratio3.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product13 = ratio1.y * (floor(sum15 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product12.x, product13.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product12.y, product13.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product12.x, product13.y), 0.0, 0.0));
        float value10 = floor(cascadeTM1Sample.x * 255.9961);
        float value11 = floor(cascadeTM1Sample1.x * 255.9961);
        float value12 = floor(cascadeTM1Sample2.x * 255.9961);
        float value13 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum17 = cascadeTM1Sample.x * 65535.0 - value10 * 256.0;
        float sum18 = cascadeTM1Sample1.x * 65535.0 - value11 * 256.0;
        float sum19 = cascadeTM1Sample2.x * 65535.0 - value12 * 256.0;
        float sum20 = cascadeTM1Sample3.x * 65535.0 - value13 * 256.0;
        float value14 = frac(product10);
        float value15 = frac(product11);
        float sum21 = 1.0 - value15;
        float sum22 = 1.0 - value14;
        float sum23 = g_outlandTileBorderSize.z * frac(sum14.x / g_cascadeDesc[1].tileScale.x)
            + g_outlandTileBorderSize.x;
        float sum24 = g_outlandTileBorderSize.w
            * frac((g_cascadeDesc[1].bound.w - input.texcoord0.z) / g_cascadeDesc[1].tileScale.y)
            + g_outlandTileBorderSize.y;
        float4 outlandTileSetSample4 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum23, sum24, trunc(sum17 - floor(sum17 * 0.0625) * 16.0)));
        float product14 = max(outlandTileSetSample4.w, 0.003921569) * (value10 * 0.003921569 * (sum21 * sum22));
        float4 outlandTileSetSample5 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum23, sum24, trunc(sum18 - floor(sum18 * 0.0625) * 16.0)));
        float product15 = max(outlandTileSetSample5.w, 0.003921569) * (value11 * 0.003921569 * (value14 * sum21));
        float4 outlandTileSetSample6 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum23, sum24, trunc(sum19 - floor(sum19 * 0.0625) * 16.0)));
        float product16 = max(outlandTileSetSample6.w, 0.003921569) * (value12 * 0.003921569 * (value15 * sum22));
        float4 outlandTileSetSample7 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum23, sum24, trunc(sum20 - floor(sum20 * 0.0625) * 16.0)));
        float product17 = max(outlandTileSetSample7.w, 0.003921569) * (value13 * 0.003921569 * (value15 * value14));
        float dotProduct1 = dot(float4(product14, product15, product16, product17), float4(1.0, 1.0, 1.0, 1.0));
        float ratio4 = product14 / dotProduct1;
        float ratio5 = product15 / dotProduct1;

        sum13 = lerp(sum13, outlandTileSetSample7.xyz * (product17 / dotProduct1)
            + (outlandTileSetSample6.xyz * (product16 / dotProduct1)
            + (outlandTileSetSample4.xyz * ratio4 + ratio5 * outlandTileSetSample5.xyz)), product9);
        cascadeNM0X = lerp(cascadeNM0Sample.x, cascadeNM1Sample.x, product9);
        value16 = normalize(float3(lerp(sum4.yx, sum16.yx, product9),
            lerp(value, sqrt(1.0 - min(dot(sum16.yx, sum16.yx), 1.0)), product9)));
    }
    else
    {
        cascadeNM0X = cascadeNM0Sample.x;
        value16 = float3(sum4.yx, value);
    }

    float3 product18 = cascadeNM0X * (saturate(dot(-g_sunLight.m_dir.xzy, value16)) * g_sunLight.m_color.xyz);
    float sum25 = sum13.x * (product18.x + max(dot(g_sh9[0].wzyx, float4(value16, 1.0)), 0.0001)) * input.texcoord4.w
        + input.texcoord4.x;
    float sum26 = sum13.y * (product18.y + max(dot(g_sh9[1].wzyx, float4(value16, 1.0)), 0.0001)) * input.texcoord4.w
        + input.texcoord4.y;
    float sum27 = sum13.z * (product18.z + max(dot(g_sh9[2].wzyx, float4(value16, 1.0)), 0.0001)) * input.texcoord4.w
        + input.texcoord4.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum27 + (sum26 + sum25)) * g_pyrometerParams.xyz
        : float3(sum25, sum26, sum27), 1.0);

    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    float2 sum2 = min(max(sum1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value1 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum3 = sum2 * g_atlasDescHM.grid.xy - value1;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value1 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value2 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value3 = floor(atlasIndirectHMSample.x - value2 / g_atlasDescHM.grid.z);
    float sum4 = value3 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum5 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum6 = (value3 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum4;
    float sum7 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum5;
    float sum8 = min(sum6, sum6 * sum3.x) + sum4;
    float sum9 = min(sum7, sum7 * sum3.y) + sum5;
    float value4 = frac(sum8);
    float value5 = frac(sum9);
    int value6 = int(sum8);
    int value7 = int(sum9);
    int value8 = value6 + 1;
    int value9 = value7 + 1;
    int value10 = 0 + 0;
    float blended = lerp(g_atlasTilesHM.Load(int3(value6 + 0, value9, value10)).x,
        g_atlasTilesHM.Load(int3(value8, value9, value10)).x, value4);
    float blended1 = lerp(lerp(g_atlasTilesHM.Load(int3(value6, value7, 0)).x,
        g_atlasTilesHM.Load(int3(value8, value7 + 0, value10)).x, value4), blended, value5);
    float4 transformed = mul(float4(float3(sum1.x, blended1, sum1.y), 1.0), g_viewProjMat);
    float4 value11 = 0 < g_cascadesCount ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value12 = max(sum1 - value11.xy, 0.0);
    float2 value13 = max(value11.zw - sum1, 0.0);
    float product = value13.y * (value12.y * (value13.x * value12.x));
    float sum11 = blended1 - g_fogParams.m_centerPosition.y;
    float2 sum10 = sum1 - g_fogParams.m_centerPosition.xz;
    float4 factor = saturate((sum1.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value14 = max(factor.yw, factor.xz);
    float value15 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - blended1 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value14.y, value14.x) : 0.0;
    float dotProduct = dot(float3(sum10.x, sum11, sum10.y), float3(sum10.x, sum11, sum10.y));
    float product1 = (0.001 < abs(sum11) ? sum11 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float value16 = rsqrt(dotProduct);
    float blended2 = lerp(1.0
        - min(exp2(-(max(dotProduct * value16 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value15);

    output.sv_position0 = float4(transformed.xy, product * product == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, blended1, sum1.y);
    output.texcoord4 = float4(blended2 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended2 * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry5()
{
    PS_OUTPUT output;

    output.sv_target0 = 0.5019608;

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtSingleIndirectionTex,
    uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    bool2 condition;
    float dotProduct, dotProduct1, dotProduct2, dotProduct3, value1;
    float2 gradientX, gradientY, sum2, sum;

    if (VtSingleIndirectionTex)
    {
        float2 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;
        float2 product = transformed * g_vtFrustum0Params.x;

        gradientX = ddx(product);
        gradientY = ddy(product);
        dotProduct = dot(gradientY, gradientY);
        dotProduct1 = dot(gradientX, gradientX);
        sum2 = transformed - floor(transformed);
    }
    else
    {
        float4 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);

        sum = transformed1.xy - floor(transformed1.xy);

        float2 product1 = transformed1.xy * g_vtFrustum1Params.x;

        gradientX = ddx(product1);
        gradientY = ddy(product1);
        dotProduct2 = dot(gradientX, gradientX);
        dotProduct3 = dot(gradientY, gradientY);
        condition = transformed1.zw == saturate(transformed1.zw);

        if (VtColorPassFilter != 1)
        {
            value1 = log2(min(dotProduct3, dotProduct2));
        }
    }

    float value;

    if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
    {
        value1 = log2(min(dotProduct, dotProduct1));
    }
    else if (!VtSingleIndirectionTex)
    {
        value = log2(max(dotProduct3, dotProduct2));
    }

    if (VtSingleIndirectionTex)
    {
        value = log2(max(dotProduct, dotProduct1));
    }

    float sum1 = max(value * 0.5 - 0.5, 0.0);

    if (VtColorPassFilter != 1)
    {
        sum1 -= min(sum1 - max(value1 * 0.5 - 0.5, 0.0), VtColorPassFilter == 6 ? 1.0 : VtColorPassFilter == 7 ? 2.0
            : VtColorPassFilter == 8 ? 3.0 : 4.0);
    }

    float value3;
    float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;

    if (!VtSingleIndirectionTex)
    {
        if (condition.y && condition.x && sum1 < g_vtFrustum1Params.y)
        {
            float value4 = floor(sum1);

            vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, value4);
        }
        else
        {
            vtFrustum1IndirectionTextureXyzw = 0.0;
        }

        if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
        {
            float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

            sum = transformed2 - floor(transformed2);
            vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, floor(sum1 - g_vtFrustum1Params.y));
        }

        value3 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
    }
    else
    {
        float value2 = floor(sum1);

        vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtFrustum0IndirectionTextureSampler, float4(sum2, 0.0, value2));
        value3 = frac(abs(vtFrustum0IndirectionTextureSample.w));
    }

    float vtFrustum0IndirectionTextureZ;

    if (!VtSingleIndirectionTex)
    {
        vtFrustum0IndirectionTextureZ = vtFrustum1IndirectionTextureXyzw.z;
    }
    else
    {
        vtFrustum0IndirectionTextureZ = vtFrustum0IndirectionTextureSample.z;
    }

    float factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
        * g_vtParams.y * g_vtParams.z);
    float product2;
    float2 product4, product5;

    if (VtColorPassFilter != 1)
    {
        product2 = value3 * 16.0;

        if (!VtUseSlowAndFastCaches)
        {
            float4 product3 = exp2(-product2) * g_vtAtlas0Params.xyxy
                * (min(max(g_screen.xxyy * float4(0.00052083336, 0.00052083336, 0.0009259259, 0.0009259259), 1.0), 2.5)
                * float4(1.06, 1.06, 0.138, 0.138) + float4(0.164, 0.164, 0.839, 0.839));

            product4 = gradientX * product3.xy;
            product5 = gradientY * product3.zw;
        }
    }

    float2 value5;
    float3 vtAtlas0TextureXyz;

    if (!VtUseSlowAndFastCaches)
    {
        if (!VtSingleIndirectionTex)
        {
            value5 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum
                + vtFrustum1IndirectionTextureXyzw.xy;
        }
        else
        {
            value5 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum2
                + vtFrustum0IndirectionTextureSample.xy;
        }
    }
    else if (VtSingleIndirectionTex)
    {
        if (vtFrustum0IndirectionTextureSample.w < 0.0)
        {
            float2 sum3 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtSlowCacheAtlas0Params.xy * sum2
                + vtFrustum0IndirectionTextureSample.xy;

            vtAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum3,
                min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0)).xyz;
        }
        else
        {
            float2 sum4 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum2
                + vtFrustum0IndirectionTextureSample.xy;
            float2 product7, product8;

            if (VtColorPassFilter != 1)
            {
                float4 product6 = exp2(-product2) * g_vtAtlas0Params.xyxy
                    * (min(max(g_screen.xxyy * float4(0.00052083336, 0.00052083336, 0.0009259259, 0.0009259259), 1.0),
                    2.5) * float4(1.06, 1.06, 0.138, 0.138) + float4(0.164, 0.164, 0.839, 0.839));

                product7 = gradientX * product6.xy;
                product8 = gradientY * product6.zw;
            }
            else
            {
                vtAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum4,
                    min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0)).xyz;
            }

            if (VtColorPassFilter != 1)
            {
                vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlasSamplerShiftSampler, sum4, product7, product8).xyz,
                    g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum4, product7, product8).xyz, factor);
            }
        }
    }
    else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
    {
        float2 sum5 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtSlowCacheAtlas0Params.xy * sum
            + vtFrustum1IndirectionTextureXyzw.xy;

        vtAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum5,
            min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0)).xyz;
    }
    else
    {
        float2 sum6 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum
            + vtFrustum1IndirectionTextureXyzw.xy;
        float2 product10, product11;

        if (VtColorPassFilter != 1)
        {
            float4 product9 = exp2(-product2) * g_vtAtlas0Params.xyxy
                * (min(max(g_screen.xxyy * float4(0.00052083336, 0.00052083336, 0.0009259259, 0.0009259259), 1.0), 2.5)
                * float4(1.06, 1.06, 0.138, 0.138) + float4(0.164, 0.164, 0.839, 0.839));

            product10 = gradientX * product9.xy;
            product11 = gradientY * product9.zw;
        }
        else
        {
            vtAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum6,
                min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0)).xyz;
        }

        if (VtColorPassFilter != 1)
        {
            vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlasSamplerShiftSampler, sum6, product10, product11).xyz,
                g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum6, product10, product11).xyz, factor);
        }
    }

    if (!VtUseSlowAndFastCaches)
    {
        if (VtColorPassFilter == 1)
        {
            vtAtlas0TextureXyz = tex2Dlod(g_vtAtlasSampler,
                float4(value5, 0.0, min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0))).xyz;
        }
        else
        {
            vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlasSamplerShiftSampler, value5, product4, product5).xyz,
                tex2Dgrad(g_vtAtlasSampler, value5, product4, product5).xyz, factor);
        }
    }

    float3 sum7 = vtAtlas0TextureXyz * input.texcoord4.w + input.texcoord4.xyz;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum7.z + (sum7.y + sum7.x)) * g_pyrometerParams.xyz
        : sum7, 1.0);

    return output;
}

VS_OUTPUT fxo_entry7(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    float2 sum2 = min(max(sum1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value1 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum3 = sum2 * g_atlasDescHM.grid.xy - value1;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value1 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value2 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value3 = floor(atlasIndirectHMSample.x - value2 / g_atlasDescHM.grid.z);
    float sum4 = value3 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum5 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum6 = (value3 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum4;
    float sum7 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum5;
    float sum8 = min(sum6, sum3.x * sum6) + sum4;
    float sum9 = min(sum7, sum3.y * sum7) + sum5;
    float value4 = frac(sum8);
    float value5 = frac(sum9);
    int value6 = int(sum8);
    int value7 = int(sum9);
    float4 atlasTilesHMSample = g_atlasTilesHM.Load(int3(value6, value7, 0));
    int value8 = value6 + 1;
    int value9 = 0 + 0;
    float4 atlasTilesHMSample1 = g_atlasTilesHM.Load(int3(value8, value7 + 0, value9));
    int value10 = value6 + 0;
    int value11 = value7 + 1;
    float blended = lerp(lerp(atlasTilesHMSample.x, atlasTilesHMSample1.x, value4),
        lerp(g_atlasTilesHM.Load(int3(value10, value11, value9)).x,
        g_atlasTilesHM.Load(int3(value8, value11, value9)).x, value4), value5);
    bool condition = 0 < g_cascadesCount;
    float2 value12 = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value13 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product = value13.y * (value12.y * (value13.x * value12.x));
    bool condition1 = condition && product * product == 0.0;
    int value14 = condition1 ? 1 : 0;
    bool condition2 = value14 < g_cascadesCount && condition1;
    float2 value15 = max(sum1 - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value16 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product1 = value16.y * (value15.y * (value16.x * value15.x));
    float4 value17 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    float cascadeHM0X;

    if (!((condition2 ? (product1 * product1 == 0.0 ? 2 : 1) : value14) != 0))
    {
        float2 ratio = (sum1 - value17.xy) / (value17.zw - value17.xy);

        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value17.xy) / (value17.zw - value17.xy);

        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }

    float2 value18 = min(max(sum1 - g_atlasDescHM.bound.xy, 0.0), max(g_atlasDescHM.bound.zw - sum1, 0.0));
    float value19 = min(value18.y, value18.x);
    float blended1 = lerp(blended, cascadeHM0X, (g_cascadesCount != 0 ? 1.0 : 0.0)
        * (1.0 - min(value19 / g_cascadeTransitionRange, 1.0)));
    float4 transformed = mul(float4(float3(sum1.x, blended1, sum1.y), 1.0), g_viewProjMat);
    float4 factor = saturate((sum1.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value20 = max(factor.yw, factor.xz);
    float value21 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - blended1 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value20.y, value20.x) : 0.0;
    float sum11 = blended1 - g_fogParams.m_centerPosition.y;
    float2 sum10 = sum1 - g_fogParams.m_centerPosition.xz;
    float dotProduct = dot(float3(sum10.x, sum11, sum10.y), float3(sum10.x, sum11, sum10.y));
    float value22 = rsqrt(dotProduct);
    float product2 = (0.001 < abs(sum11) ? sum11 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float blended2 = lerp(1.0
        - min(exp2(-(max(dotProduct * value22 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0),
        1.0, value21);
    float4 value23 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value24 = max(sum1 - value23.xy, 0.0);
    float2 value25 = max(value23.zw - sum1, 0.0);
    float product3 = value25.y * (value24.y * (value25.x * value24.x));

    output.sv_position0 = float4(transformed.xy, product3 * product3 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, blended1, sum1.y);
    output.texcoord4 = float4(blended2 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended2 * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtSingleIndirectionTex,
    uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    bool condition1 = 0 < g_cascadesCount;
    float2 value6 = max(input.texcoord0.xz - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value7 = max(g_cascadeDesc[0].bound.zw - input.texcoord0.xz, 0.0);
    float product6 = value7.y * (value6.y * (value7.x * value6.x));
    bool condition2 = condition1 && product6 * product6 == 0.0;
    int value8 = condition2 ? 1 : 0;
    bool condition3 = value8 < g_cascadesCount && condition2;
    float2 value9 = max(input.texcoord0.xz - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value10 = max(g_cascadeDesc[1].bound.zw - input.texcoord0.xz, 0.0);
    float product7 = value10.y * (value9.y * (value9.x * value10.x));
    float4 value11 = condition3 ? g_cascadeDesc[1].bound : condition1 ? g_cascadeDesc[0].bound : 0.0;
    uint value12 = condition3 ? (product7 * product7 == 0.0 ? 2u : 1u) : uint(value8);
    bool condition4 = value12 != 0u;
    float cascadeNM0X, value13;
    float2 sum3;

    if (!condition4)
    {
        float2 ratio = (input.texcoord0.xz - value11.xy) / (value11.zw - value11.xy);
        float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, 1.0 - ratio.y));

        sum3 = cascadeNM0Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM0Sample.x;
        value13 = sqrt(1.0 - min(dot(sum3.yx, sum3.yx), 1.0));
    }
    else
    {
        float2 ratio1 = (input.texcoord0.xz - value11.xy) / (value11.zw - value11.xy);
        float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio1.x, 1.0 - ratio1.y));

        sum3 = cascadeNM1Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM1Sample.x;
        value13 = sqrt(1.0 - min(dot(sum3.yx, sum3.yx), 1.0));
    }

    float value28, value29, value31, value30;
    int value32, value33, value34, value35;

    if (!condition4)
    {
        float2 ratio2 = (input.texcoord0.xz - value11.xy) / (value11.zw - value11.xy);
        float sum4 = 1.0 - ratio2.y;
        float product8 = ratio2.x * g_cascadeTMSize.x;
        float product9 = sum4 * g_cascadeTMSize.y;
        float2 ratio3 = 1.0 / g_cascadeTMSize.xy;
        float value14 = floor(product8);
        float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
            float4(float2(ratio3.x * (value14 + 0.5), ratio3.y * (floor(product9) + 0.5)), 0.0, 0.0));
        float2 product10 = ratio3.x * (floor(ratio2.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product11 = ratio3.y * (floor(sum4 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product10.x, product11.x), 0.0, 0.0));
        float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product10.y, product11.y), 0.0, 0.0));
        float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product10.x, product11.y), 0.0, 0.0));
        float value15 = floor(cascadeTM0Sample.x * 255.9961);
        float value16 = floor(cascadeTM0Sample1.x * 255.9961);
        float value17 = floor(cascadeTM0Sample2.x * 255.9961);
        float value18 = floor(cascadeTM0Sample3.x * 255.9961);
        float sum5 = cascadeTM0Sample.x * 65535.0 - value15 * 256.0;
        float sum6 = cascadeTM0Sample1.x * 65535.0 - value16 * 256.0;
        float sum7 = cascadeTM0Sample2.x * 65535.0 - value17 * 256.0;
        float sum8 = cascadeTM0Sample3.x * 65535.0 - value18 * 256.0;
        float value19 = frac(product8);
        float value20 = frac(product9);
        float sum9 = 1.0 - value20;
        float sum10 = 1.0 - value19;

        value28 = value15 * 0.003921569 * (sum9 * sum10);
        value32 = int(sum5 - floor(sum5 * 0.0625) * 16.0);
        value29 = value16 * 0.003921569 * (value19 * sum9);
        value31 = value18 * 0.003921569 * (value20 * value19);
        value33 = int(sum6 - floor(sum6 * 0.0625) * 16.0);
        value34 = int(sum7 - floor(sum7 * 0.0625) * 16.0);
        value35 = int(sum8 - floor(sum8 * 0.0625) * 16.0);
        value30 = value17 * 0.003921569 * (value20 * sum10);
    }
    else
    {
        float2 ratio4 = (input.texcoord0.xz - value11.xy) / (value11.zw - value11.xy);
        float sum11 = 1.0 - ratio4.y;
        float product12 = ratio4.x * g_cascadeTMSize.x;
        float product13 = sum11 * g_cascadeTMSize.y;
        float2 ratio5 = 1.0 / g_cascadeTMSize.xy;
        float value21 = floor(product12);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio5.x * (value21 + 0.5), ratio5.y * (floor(product13) + 0.5)), 0.0, 0.0));
        float2 product14 = ratio5.x * (floor(ratio4.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product15 = ratio5.y * (floor(sum11 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product14.x, product15.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product14.y, product15.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product14.x, product15.y), 0.0, 0.0));
        float value22 = floor(cascadeTM1Sample.x * 255.9961);
        float value23 = floor(cascadeTM1Sample1.x * 255.9961);
        float value24 = floor(cascadeTM1Sample2.x * 255.9961);
        float value25 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum12 = cascadeTM1Sample.x * 65535.0 - value22 * 256.0;
        float sum13 = cascadeTM1Sample1.x * 65535.0 - value23 * 256.0;
        float sum14 = cascadeTM1Sample2.x * 65535.0 - value24 * 256.0;
        float sum15 = cascadeTM1Sample3.x * 65535.0 - value25 * 256.0;
        float value26 = frac(product12);
        float value27 = frac(product13);
        float sum16 = 1.0 - value27;
        float sum17 = 1.0 - value26;

        value28 = value22 * 0.003921569 * (sum16 * sum17);
        value32 = int(sum12 - floor(sum12 * 0.0625) * 16.0);
        value29 = value23 * 0.003921569 * (value26 * sum16);
        value31 = value25 * 0.003921569 * (value27 * value26);
        value33 = int(sum13 - floor(sum13 * 0.0625) * 16.0);
        value34 = int(sum14 - floor(sum14 * 0.0625) * 16.0);
        value35 = int(sum15 - floor(sum15 * 0.0625) * 16.0);
        value30 = value24 * 0.003921569 * (value27 * sum17);
    }

    float sum18 = g_outlandTileBorderSize.z
        * frac((input.texcoord0.x - value11.x) / g_cascadeDesc[value12].tileScale.x) + g_outlandTileBorderSize.x;
    float sum19 = g_outlandTileBorderSize.w
        * frac((value11.w - input.texcoord0.z) / g_cascadeDesc[value12].tileScale.y) + g_outlandTileBorderSize.y;
    float4 outlandTileSetSample = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum18, sum19, float(value32)));
    float product16 = max(outlandTileSetSample.w, 0.003921569) * value28;
    float4 outlandTileSetSample1 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum18, sum19, float(value33)));
    float product17 = max(outlandTileSetSample1.w, 0.003921569) * value29;
    float4 outlandTileSetSample2 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum18, sum19, float(value34)));
    float product18 = max(outlandTileSetSample2.w, 0.003921569) * value30;
    float4 outlandTileSetSample3 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum18, sum19, float(value35)));
    float product19 = max(outlandTileSetSample3.w, 0.003921569) * value31;
    float dotProduct4 = dot(float4(product16, product17, product18, product19), float4(1.0, 1.0, 1.0, 1.0));
    float ratio6 = product16 / dotProduct4;
    float3 sum20 = outlandTileSetSample3.xyz * (product19 / dotProduct4)
        + (outlandTileSetSample2.xyz * (product18 / dotProduct4)
        + (outlandTileSetSample.xyz * ratio6 + product17 / dotProduct4 * outlandTileSetSample1.xyz));
    float2 sum21 = g_atlasDescHM.bound.zw - g_atlasDescHM.bound.xy;
    float product20 = min(sum21.y, sum21.x) * 0.1;
    float2 value36 = min(max(g_atlasDescHM.bound.zw - input.texcoord0.xz, 0.0),
        max(input.texcoord0.xz - g_atlasDescHM.bound.xy, 0.0));
    float product21 = (1.0 - min(min(value36.y, value36.x) / product20, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float3 product22 = cascadeNM0X
        * (saturate(dot(-g_sunLight.m_dir.xzy, float3(sum3.yx, value13))) * g_sunLight.m_color.xyz);
    bool2 condition;
    float dotProduct, dotProduct1, dotProduct2, dotProduct3, value1;
    float2 sum, gradientX, gradientY, sum1;

    if (VtSingleIndirectionTex)
    {
        float2 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

        sum = transformed - floor(transformed);

        float2 product = transformed * g_vtFrustum0Params.x;

        gradientX = ddx(product);
        gradientY = ddy(product);
        dotProduct = dot(gradientX, gradientX);
        dotProduct1 = dot(gradientY, gradientY);
    }
    else
    {
        float4 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);

        sum1 = transformed1.xy - floor(transformed1.xy);

        float2 product1 = transformed1.xy * g_vtFrustum1Params.x;

        gradientX = ddx(product1);
        gradientY = ddy(product1);
        dotProduct2 = dot(gradientX, gradientX);
        dotProduct3 = dot(gradientY, gradientY);
        condition = transformed1.zw == saturate(transformed1.zw);

        if (VtColorPassFilter != 1)
        {
            value1 = log2(min(dotProduct3, dotProduct2));
        }
    }

    float value;

    if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
    {
        value1 = log2(min(dotProduct1, dotProduct));
    }
    else if (!VtSingleIndirectionTex)
    {
        value = log2(max(dotProduct3, dotProduct2));
    }

    if (VtSingleIndirectionTex)
    {
        value = log2(max(dotProduct1, dotProduct));
    }

    float sum2 = max(value * 0.5 - 0.5, 0.0);

    if (VtColorPassFilter != 1)
    {
        sum2 -= min(sum2 - max(value1 * 0.5 - 0.5, 0.0), VtColorPassFilter == 6 ? 1.0 : VtColorPassFilter == 7 ? 2.0
            : VtColorPassFilter == 8 ? 3.0 : 4.0);
    }

    float value3;
    float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;

    if (!VtSingleIndirectionTex)
    {
        if (condition.y && condition.x && sum2 < g_vtFrustum1Params.y)
        {
            float value4 = floor(sum2);

            vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum1, value4);
        }
        else
        {
            vtFrustum1IndirectionTextureXyzw = 0.0;
        }

        if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
        {
            float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

            sum1 = transformed2 - floor(transformed2);
            vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum1, floor(sum2 - g_vtFrustum1Params.y));
        }

        value3 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
    }
    else
    {
        float value2 = floor(sum2);

        vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtFrustum0IndirectionTextureSampler, float4(sum, 0.0, value2));
        value3 = frac(abs(vtFrustum0IndirectionTextureSample.w));
    }

    float vtFrustum0IndirectionTextureZ;

    if (!VtSingleIndirectionTex)
    {
        vtFrustum0IndirectionTextureZ = vtFrustum1IndirectionTextureXyzw.z;
    }
    else
    {
        vtFrustum0IndirectionTextureZ = vtFrustum0IndirectionTextureSample.z;
    }

    float factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
        * g_vtParams.y * g_vtParams.z);
    float product2;
    float2 product4, product5;

    if (VtColorPassFilter != 1)
    {
        product2 = value3 * 16.0;

        if (!VtUseSlowAndFastCaches)
        {
            float4 product3 = exp2(-product2) * g_vtAtlas0Params.xyxy
                * (min(max(g_screen.xxyy * float4(0.00052083336, 0.00052083336, 0.0009259259, 0.0009259259), 1.0), 2.5)
                * float4(1.06, 1.06, 0.138, 0.138) + float4(0.164, 0.164, 0.839, 0.839));

            product4 = gradientX * product3.xy;
            product5 = gradientY * product3.zw;
        }
    }

    float2 value5;
    float3 vtAtlas0TextureXyz;

    if (!VtUseSlowAndFastCaches)
    {
        if (!VtSingleIndirectionTex)
        {
            value5 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum1
                + vtFrustum1IndirectionTextureXyzw.xy;
        }
        else
        {
            value5 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum
                + vtFrustum0IndirectionTextureSample.xy;
        }
    }
    else if (VtSingleIndirectionTex)
    {
        if (vtFrustum0IndirectionTextureSample.w < 0.0)
        {
            float2 sum22 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtSlowCacheAtlas0Params.xy * sum
                + vtFrustum0IndirectionTextureSample.xy;

            vtAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum22,
                min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0)).xyz;
        }
        else
        {
            float2 sum23 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum
                + vtFrustum0IndirectionTextureSample.xy;
            float2 product24, product25;

            if (VtColorPassFilter != 1)
            {
                float4 product23 = exp2(-product2) * g_vtAtlas0Params.xyxy
                    * (min(max(g_screen.xxyy * float4(0.00052083336, 0.00052083336, 0.0009259259, 0.0009259259), 1.0),
                    2.5) * float4(1.06, 1.06, 0.138, 0.138) + float4(0.164, 0.164, 0.839, 0.839));

                product24 = gradientX * product23.xy;
                product25 = gradientY * product23.zw;
            }
            else
            {
                vtAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum23,
                    min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0)).xyz;
            }

            if (VtColorPassFilter != 1)
            {
                vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlasSamplerShiftSampler, sum23, product24, product25).xyz,
                    g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum23, product24, product25).xyz, factor);
            }
        }
    }
    else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
    {
        float2 sum24 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtSlowCacheAtlas0Params.xy * sum1
            + vtFrustum1IndirectionTextureXyzw.xy;

        vtAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum24,
            min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0)).xyz;
    }
    else
    {
        float2 sum25 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum1
            + vtFrustum1IndirectionTextureXyzw.xy;
        float2 product27, product28;

        if (VtColorPassFilter != 1)
        {
            float4 product26 = exp2(-product2) * g_vtAtlas0Params.xyxy
                * (min(max(g_screen.xxyy * float4(0.00052083336, 0.00052083336, 0.0009259259, 0.0009259259), 1.0), 2.5)
                * float4(1.06, 1.06, 0.138, 0.138) + float4(0.164, 0.164, 0.839, 0.839));

            product27 = gradientX * product26.xy;
            product28 = gradientY * product26.zw;
        }
        else
        {
            vtAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum25,
                min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0)).xyz;
        }

        if (VtColorPassFilter != 1)
        {
            vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlasSamplerShiftSampler, sum25, product27, product28).xyz,
                g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum25, product27, product28).xyz, factor);
        }
    }

    if (!VtUseSlowAndFastCaches)
    {
        if (VtColorPassFilter == 1)
        {
            vtAtlas0TextureXyz = tex2Dlod(g_vtAtlasSampler,
                float4(value5, 0.0, min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0))).xyz;
        }
        else
        {
            vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlasSamplerShiftSampler, value5, product4, product5).xyz,
                tex2Dgrad(g_vtAtlasSampler, value5, product4, product5).xyz, factor);
        }
    }

    float sum26 = lerp(vtAtlas0TextureXyz.x, sum20.x
        * (product22.x + max(dot(g_sh9[0].wzyx, float4(sum3.yx, value13, 1.0)), 0.0001)), product21)
        * input.texcoord4.w + input.texcoord4.x;
    float sum27 = lerp(vtAtlas0TextureXyz.y, sum20.y
        * (product22.y + max(dot(g_sh9[1].wzyx, float4(sum3.yx, value13, 1.0)), 0.0001)), product21)
        * input.texcoord4.w + input.texcoord4.y;
    float sum28 = lerp(vtAtlas0TextureXyz.z, sum20.z
        * (product22.z + max(dot(g_sh9[2].wzyx, float4(sum3.yx, value13, 1.0)), 0.0001)), product21)
        * input.texcoord4.w + input.texcoord4.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum28 + (sum27 + sum26)) * g_pyrometerParams.xyz
        : float3(sum26, sum27, sum28), 1.0);

    return output;
}

technique AdaptiveMeshCascade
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
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique AdaptiveMeshCrossCascade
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
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique AdaptiveMeshEdgeDrawer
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
            DepthAccess = (g_destructibleOverlay) ? READ : READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GREATER;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = GREEN;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

technique AdaptiveMeshInner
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
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry6(g_vtColorPassFilter, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
    }
}

technique AdaptiveMeshInnerToCascade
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
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry8(g_vtColorPassFilter, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
    }
}

