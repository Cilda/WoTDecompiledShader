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
float g_blendMacroInfluence = 1.0;
float g_blendGlobalThreshold = 0.5;
float4 g_vtTileParams;
float4 g_vtTileParams2;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_isWireframe = false : [true, false];
selection int g_anisotropy = 8 : [1, 2, 4, 8];
selection int g_tilesAnisotropy = 8 : [1, 2, 4, 8];
selection int g_blockLayersCount = 1 : [1, 2];
selection uint g_cascadesMipBias = 0 : [0, 1, 2];
selection int g_blendMode = 0 : [0, 1];
selection bool g_readDetail = true : [false, true];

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

SamplerState SS_TILES_BILINEAR_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_blendMapSampler0Sampler = sampler_state
{
    Texture = g_blendMap0;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_blendMapSampler1Sampler = sampler_state
{
    Texture = g_blendMap1;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_blendMapSampler2Sampler = sampler_state
{
    Texture = g_blendMap2;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_blendMapSampler3Sampler = sampler_state
{
    Texture = g_blendMap3;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_globalAlbedoMapSampler = sampler_state
{
    Texture = g_globalAlbedoMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_holesMapSampler = sampler_state
{
    Texture = g_holesMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_normalMapSampler = sampler_state
{
    Texture = g_normalMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_shadowMapSampler = sampler_state
{
    Texture = g_shadowMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float2 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 product = input.texcoord0.xy * g_terrainScale;
    float3 sum = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;

    output.sv_position0 = mul(float4(sum, 1.0), g_viewProjMat);
    output.texcoord0 = sum;
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * input.texcoord0.xyxy
        + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = float4(g_blockDataVS.shadowSize.y * input.texcoord0.xy + g_blockDataVS.shadowSize.x,
        (sum.xz * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw)
        * float2(1.0, -1.0) + float2(0.0, 1.0));
    output.texcoord3 = 0.0;
    output.texcoord4 = input.texcoord0.xy;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    if (0.0001 >= tex2D(g_holesMapSampler, input.texcoord4).x)
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

static const float4 fxo_table2_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input, uniform int BlendMode, uniform int BlockLayersCount, uniform bool ReadDetail)
{
    PS_OUTPUT_1 output;
    float sum = dot(g_blockDataPS[0].layerUProjection[2].xyz, input.texcoord0) + 0.5;
    float sum1 = 0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, input.texcoord0) * 1.0;
    float sum2 = dot(g_blockDataPS[0].layerUProjection[3].xyz, input.texcoord0) + 0.5;
    float sum3 = 0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, input.texcoord0) * 1.0;
    float product = sum * 0.125;
    float product1 = sum2 * 0.125;
    float4 albedoHeightMacroArraySample = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * frac(product1) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum3 * 0.125)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.w), g_vtTileParams.y);
    float4 albedoHeightMacroArraySample1 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * frac(product) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum1 * 0.125)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.z), g_vtTileParams.y);
    float sum4 = dot(g_blockDataPS[0].layerUProjection[0].xyz, input.texcoord0) + 0.5;
    float sum5 = 0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, input.texcoord0) * 1.0;
    float sum6 = dot(g_blockDataPS[0].layerUProjection[1].xyz, input.texcoord0) + 0.5;
    float sum7 = 0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, input.texcoord0) * 1.0;
    float product2 = sum4 * 0.125;
    float product3 = sum6 * 0.125;
    float4 albedoHeightMacroArraySample2 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * frac(product2) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum5 * 0.125)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.x), g_vtTileParams.y);
    float4 albedoHeightMacroArraySample3 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * frac(product3) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum7 * 0.125)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.y), g_vtTileParams.y);
    float2 product8 = tex2D(g_blendMapSampler0Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.yx;
    float2 product9 = tex2D(g_blendMapSampler1Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.wz;
    float dotProduct = dot(float4(product8.yx, product9.yx), float4(1.0, 1.0, 1.0, 1.0));
    float2 product34 = input.texcoord0.xz * 0.5;
    float2 gradientX = ddx(product34);
    float2 gradientY = ddy(product34);
    float dotProduct2 = dot(gradientX, gradientX);
    float dotProduct4 = dot(gradientY, gradientY);
    float value14;

    if (BlendMode == 0 && (BlockLayersCount == 2 || !ReadDetail) || BlendMode == 1 && ReadDetail)
    {
        value14 = max(dotProduct2, dotProduct4);
    }
    else
    {
        value14 = max(dotProduct4, dotProduct2);
    }

    float factor2 = saturate(lerp(g_vtTileParams.z, min(value14, 1.0), g_vtTileParams2.w)
        * (g_vtTileParams2.w * (g_vtTileParams.z - 1.0) + 1.0) + g_vtTileParams2.y);
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2.zw, 0.0, 0.0));
    float2 sum30 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float dotProduct7 = dot(sum30.yx, sum30.yx);

    output.sv_target0.w = 1.0;
    output.sv_target1 = float4(normalize(float3(sum30.y, sqrt(1.0 - min(dotProduct7, 1.0)), sum30.x)).xz * 0.5 + 0.5,
        tex2D(g_shadowMapSampler, input.texcoord2.xy).y, 1.0);

    float value2, value3, value, value1;
    float4 albedoHeightArraySample, albedoHeightArraySample1, albedoHeightArraySample2, albedoHeightArraySample3;

    if (ReadDetail)
    {
        albedoHeightArraySample = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum1)
            + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.z), g_vtTileParams.x);
        albedoHeightArraySample1 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum2) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum3)
            + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.w), g_vtTileParams.x);
        value = max(albedoHeightArraySample.w, 0.003921569);
        value1 = max(albedoHeightArraySample1.w, 0.003921569);
        albedoHeightArraySample2 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum4) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum5)
            + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.x), g_vtTileParams.x);
        value2 = max(albedoHeightArraySample2.w, 0.003921569);
        albedoHeightArraySample3 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum6) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum7)
            + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.y), g_vtTileParams.x);
        value3 = max(albedoHeightArraySample3.w, 0.003921569);
    }

    float factor3, blended6, sum19, sum20, product36, sum21, blended7, blended8, blended9;
    float3 blended, blended1, factor, factor4, sum22, sum23, sum24;

    if (BlendMode == 0 || ReadDetail)
    {
        float2 product35 = input.texcoord0.xz * 16.0;
        float2 gradientX1 = ddx(product35);
        float2 gradientY1 = ddy(product35);
        float dotProduct3 = dot(gradientX1, gradientX1);
        float dotProduct5 = dot(gradientY1, gradientY1);
        float value15;

        if (BlockLayersCount == 1 && BlendMode == 0 || !ReadDetail)
        {
            value15 = max(dotProduct5, dotProduct3);
        }
        else
        {
            value15 = max(dotProduct3, dotProduct5);
        }

        factor3 = saturate(lerp(g_vtTileParams.w, pow(min(value15, 1.0), 0.25), g_vtTileParams2.w)
            * (g_vtTileParams2.w * (g_vtTileParams.w - 1.0) + 1.0) + g_vtTileParams2.x);
        sum20 = 1.0 - factor2;

        if (BlendMode == 0)
        {
            if (!ReadDetail)
            {
                blended = lerp(albedoHeightMacroArraySample.xyz, saturate(albedoHeightMacroArraySample.xyz),
                    g_blockDataPS[0].blendMacroInfluence[3].x);
                blended1 = lerp(albedoHeightMacroArraySample1.xyz, saturate(albedoHeightMacroArraySample1.xyz),
                    g_blockDataPS[0].blendMacroInfluence[2].x);
                factor = saturate(albedoHeightMacroArraySample2.xyz);
            }

            sum19 = factor3 * g_vtTileParams2.z + factor2;

            if (ReadDetail)
            {
                blended6 = lerp(albedoHeightArraySample2.w, albedoHeightMacroArraySample2.w, factor3);
                blended7 = lerp(albedoHeightArraySample3.w, albedoHeightMacroArraySample3.w, factor3);
                blended8 = lerp(albedoHeightArraySample.w, albedoHeightMacroArraySample1.w, factor3);
                blended9 = lerp(albedoHeightArraySample1.w, albedoHeightMacroArraySample.w, factor3);
            }
        }

        if (ReadDetail)
        {
            float sum18 = 1.0 - factor3;

            product36 = sum20 * sum18;

            if (BlendMode == 0)
            {
                factor4 = saturate(albedoHeightMacroArraySample.xyz - g_blockDataPS[0].tileColor[3].xyz * product36);
                sum21 = 1.0 - sum18 * sum20;
                sum22 = g_blockDataPS[0].blendMacroInfluence[0].x
                    * (saturate(albedoHeightMacroArraySample2.xyz - g_blockDataPS[0].tileColor[0].xyz * product36)
                    - albedoHeightMacroArraySample2.xyz * sum21) + sum21 * albedoHeightMacroArraySample2.xyz;
                sum23 = g_blockDataPS[0].blendMacroInfluence[1].x
                    * (saturate(albedoHeightMacroArraySample3.xyz - g_blockDataPS[0].tileColor[1].xyz * product36)
                    - albedoHeightMacroArraySample3.xyz * sum21) + sum21 * albedoHeightMacroArraySample3.xyz;
                sum24 = g_blockDataPS[0].blendMacroInfluence[2].x
                    * (saturate(albedoHeightMacroArraySample1.xyz - g_blockDataPS[0].tileColor[2].xyz * product36)
                    - albedoHeightMacroArraySample1.xyz * sum21) + sum21 * albedoHeightMacroArraySample1.xyz;
            }
        }
    }

    float value4, value8, product31, blended4, value5, value6, value7, blended5, product12, product13, product32,
        product33, product30;
    float2 ratio3, ratio2;
    float3 blended2, blended3, factor1, sum25, sum26, sum27, factor5;
    float4 albedoHeightArraySample4, albedoHeightArraySample5, albedoHeightMacroArraySample4,
        albedoHeightMacroArraySample5, albedoHeightArraySample6, albedoHeightArraySample7,
        albedoHeightMacroArraySample6, albedoHeightMacroArraySample7;

    if (BlockLayersCount == 2)
    {
        float sum8 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0) + 0.5;
        float sum9 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0) * 1.0;
        float sum10 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0) + 0.5;
        float sum11 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0) * 1.0;
        float product4 = sum8 * 0.125;
        float product5 = sum10 * 0.125;

        albedoHeightMacroArraySample4 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(product4) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum9 * 0.125)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), g_vtTileParams.y);
        albedoHeightMacroArraySample5 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(product5) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum11 * 0.125)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), g_vtTileParams.y);

        float sum12 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0) + 0.5;
        float sum13 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0) * 1.0;
        float sum14 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0) + 0.5;
        float sum15 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0) * 1.0;
        float product6 = sum12 * 0.125;
        float product7 = sum14 * 0.125;

        albedoHeightMacroArraySample6 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(product6) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum13 * 0.125)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z), g_vtTileParams.y);
        albedoHeightMacroArraySample7 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(product7) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum15 * 0.125)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w), g_vtTileParams.y);

        float2 product10 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        float2 product11 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;

        dotProduct += dot(float4(product10.yx, product11.yx), float4(1.0, 1.0, 1.0, 1.0));
        ratio2 = product10 / dotProduct;
        ratio3 = product11 / dotProduct;
        product30 = max(albedoHeightMacroArraySample4.w, 0.003921569) * ratio2.y;
        product31 = max(albedoHeightMacroArraySample5.w, 0.003921569) * ratio2.x;
        product32 = max(albedoHeightMacroArraySample6.w, 0.003921569) * ratio3.y;
        product33 = max(albedoHeightMacroArraySample7.w, 0.003921569) * ratio3.x;

        if (ReadDetail)
        {
            albedoHeightArraySample4 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
                float3(g_tileBorderSize.z * frac(sum8) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum9)
                + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), g_vtTileParams.x);
            albedoHeightArraySample5 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
                float3(g_tileBorderSize.z * frac(sum10) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum11)
                + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), g_vtTileParams.x);
            albedoHeightArraySample6 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
                float3(g_tileBorderSize.z * frac(sum12) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum13)
                + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z), g_vtTileParams.x);
            albedoHeightArraySample7 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
                float3(g_tileBorderSize.z * frac(sum14) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum15)
                + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w), g_vtTileParams.x);
            value4 = max(albedoHeightArraySample4.w, 0.003921569);
            value5 = max(albedoHeightArraySample5.w, 0.003921569);
            value6 = max(albedoHeightArraySample6.w, 0.003921569);
            value7 = max(albedoHeightArraySample7.w, 0.003921569);
            product12 = value6 * ratio3.y;
            product13 = value7 * ratio3.x;
            value8 = max(value5 * ratio2.x, value4 * ratio2.y);

            if (BlendMode == 0)
            {
                blended4 = lerp(albedoHeightArraySample4.w, albedoHeightMacroArraySample4.w, factor3);
                blended5 = lerp(albedoHeightArraySample5.w, albedoHeightMacroArraySample5.w, factor3);
                sum25 = g_blockDataPS[1].blendMacroInfluence[0].x
                    * (saturate(albedoHeightMacroArraySample4.xyz - g_blockDataPS[1].tileColor[0].xyz * product36)
                    - albedoHeightMacroArraySample4.xyz * sum21) + sum21 * albedoHeightMacroArraySample4.xyz;
                sum26 = g_blockDataPS[1].blendMacroInfluence[1].x
                    * (saturate(albedoHeightMacroArraySample5.xyz - g_blockDataPS[1].tileColor[1].xyz * product36)
                    - albedoHeightMacroArraySample5.xyz * sum21) + sum21 * albedoHeightMacroArraySample5.xyz;
                sum27 = g_blockDataPS[1].blendMacroInfluence[2].x
                    * (saturate(albedoHeightMacroArraySample6.xyz - g_blockDataPS[1].tileColor[2].xyz * product36)
                    - albedoHeightMacroArraySample6.xyz * sum21) + sum21 * albedoHeightMacroArraySample6.xyz;
                factor5 = saturate(albedoHeightMacroArraySample7.xyz - g_blockDataPS[1].tileColor[3].xyz * product36);
            }
        }
        else if (BlendMode == 0)
        {
            blended2 = lerp(albedoHeightMacroArraySample7.xyz, saturate(albedoHeightMacroArraySample7.xyz),
                g_blockDataPS[1].blendMacroInfluence[3].x);
            blended3 = lerp(albedoHeightMacroArraySample6.xyz, saturate(albedoHeightMacroArraySample6.xyz),
                g_blockDataPS[1].blendMacroInfluence[2].x);
            factor1 = saturate(albedoHeightMacroArraySample5.xyz);
        }
    }

    float2 ratio = product8 / dotProduct;
    float2 ratio1 = product9 / dotProduct;
    float product26 = max(albedoHeightMacroArraySample2.w, 0.003921569) * ratio.y;
    float product27 = max(albedoHeightMacroArraySample3.w, 0.003921569) * ratio.x;
    float product28 = max(albedoHeightMacroArraySample1.w, 0.003921569) * ratio1.y;
    float product29 = max(albedoHeightMacroArraySample.w, 0.003921569) * ratio1.x;
    float dotProduct1 = dot(float4(product26, product27, product28, product29), float4(1.0, 1.0, 1.0, 1.0));
    float product23, product37, dotProduct8, product24, product39, product22, product25, product38, product40;

    if (ReadDetail)
    {
        float product14 = value2 * ratio.y;
        float product15 = value3 * ratio.x;
        float product16 = value * ratio1.y;
        float product17 = value1 * ratio1.x;
        float product18 = value2 * ratio.y;
        float value9;

        if (BlockLayersCount == 1)
        {
            value9 = product18;
        }
        else
        {
            value9 = product14;
        }

        float product19 = value3 * ratio.x;
        float value10;

        if (BlockLayersCount == 1)
        {
            value10 = product19;
        }
        else
        {
            value10 = product15;
        }

        float product20 = value * ratio1.y;
        float value11;

        if (BlockLayersCount == 1)
        {
            value11 = product20;
        }
        else
        {
            value11 = product16;
        }

        float product21 = value1 * ratio1.x;
        float value13, value12;

        if (BlockLayersCount == 1)
        {
            value12 = product21;
        }
        else
        {
            value12 = product17;
            value13 = max(max(max(max(product21, product20), max(product19, product18)), 0.0),
                max(max(product13, product12), value8));
            product22 = max(value4 * ratio2.y - value13 + 0.05, 0.0) * ratio2.y;
            product23 = max(value5 * ratio2.x - value13 + 0.05, 0.0) * ratio2.x;
            product24 = max(value6 * ratio3.y - value13 + 0.05, 0.0) * ratio3.y;
            product25 = max(value7 * ratio3.x - value13 + 0.05, 0.0) * ratio3.x;
        }

        if (BlockLayersCount == 1)
        {
            value13 = max(max(max(product17, product16), max(product15, product14)), 0.0);
        }

        product37 = max(value9 + 0.05 - value13, 0.0) * ratio.y;
        product38 = max(value10 + 0.05 - value13, 0.0) * ratio.x;
        product39 = max(value11 + 0.05 - value13, 0.0) * ratio1.y;
        product40 = max(value12 + 0.05 - value13, 0.0) * ratio1.x;
        dotProduct8 = dot(float4(product37, product38, product39, product40), float4(1.0, 1.0, 1.0, 1.0));

        if (BlockLayersCount == 2)
        {
            dotProduct8 += dot(float4(product22, product23, product24, product25), float4(1.0, 1.0, 1.0, 1.0));
        }
    }

    float ratio9, ratio10, ratio11, ratio8;
    uint value18;

    if (BlockLayersCount == 2)
    {
        dotProduct1 += dot(float4(product30, product31, product32, product33), float4(1.0, 1.0, 1.0, 1.0));
        ratio8 = product30 / dotProduct1;
        ratio9 = product31 / dotProduct1;
        ratio10 = product32 / dotProduct1;
        ratio11 = product33 / dotProduct1;

        if (BlendMode == 0 && !ReadDetail)
        {
            bool condition = ratio10 < ratio9;
            uint value16 = ratio11 < ratio9 ? 1u : 3u;
            uint value17 = ratio11 < ratio10 ? 2u : 3u;

            value18 = ratio9 < ratio8 ? (ratio10 < ratio8 ? (ratio11 < ratio8 ? 0u : 3u) : value17) : condition
                ? value16 : value17;
        }
    }

    float3 sum29;

    if (BlendMode == 0)
    {
        float3 sum28 = g_blockDataPS[0].tileMacroColor[3].xyz * ratio1.x
            + (g_blockDataPS[0].tileMacroColor[2].xyz * ratio1.y
            + (g_blockDataPS[0].tileMacroColor[0].xyz * ratio.y + ratio.x * g_blockDataPS[0].tileMacroColor[1].xyz));

        if (BlockLayersCount == 2)
        {
            sum28 = g_blockDataPS[1].tileMacroColor[3].xyz * ratio3.x
                + (g_blockDataPS[1].tileMacroColor[2].xyz * ratio3.y
                + (g_blockDataPS[1].tileMacroColor[1].xyz * ratio2.x
                + (g_blockDataPS[1].tileMacroColor[0].xyz * ratio2.y + sum28)));
        }

        sum29 = globalAlbedoMapSample.xyz - sum20 * sum28 * g_vtTileParams2.z;
    }

    float ratio4 = product26 / dotProduct1;
    float ratio5 = product27 / dotProduct1;
    float ratio6 = product28 / dotProduct1;
    float ratio7 = product29 / dotProduct1;
    bool condition3, condition4, condition6, condition8;
    float blended11, blended14, product41, blended12, blended13, blended10, blended15, blended17, blended16;
    float3 sum17, sum31, sum32, sum16;
    uint value22, value30, value26;

    if (!ReadDetail)
    {
        if (BlendMode == 1)
        {
            sum16 = albedoHeightMacroArraySample.xyz * ratio7
                + (albedoHeightMacroArraySample1.xyz * ratio6
                + (albedoHeightMacroArraySample2.xyz * ratio4 + ratio5 * albedoHeightMacroArraySample3.xyz));
        }
        else
        {
            sum17 = blended * ratio7
                + (blended1 * ratio6 + (lerp(albedoHeightMacroArraySample2.xyz, factor,
                g_blockDataPS[0].blendMacroInfluence[0].x) * ratio4
                + lerp(albedoHeightMacroArraySample3.xyz, saturate(albedoHeightMacroArraySample3.xyz),
                g_blockDataPS[0].blendMacroInfluence[1].x) * ratio5));

            bool condition1 = ratio6 < ratio5;
            uint value19 = ratio7 < ratio5 ? 1u : 3u;
            uint value20 = ratio7 < ratio6 ? 2u : 3u;
            uint value21 = ratio5 < ratio4 ? (ratio6 < ratio4 ? (ratio7 < ratio4 ? 0u : 3u) : value20) : condition1
                ? value19 : value20;
            float dotProduct6 = dot(float4(ratio4, ratio5, ratio6, ratio7), fxo_table2_0[value21]);
            bool condition2 = 0.0 < dotProduct6;

            value22 = condition2 ? value21 : 0u;

            if (BlockLayersCount == 2)
            {
                condition3 = (condition2 ? dotProduct6 : 0.0) < dot(float4(ratio8, ratio9, ratio10, ratio11),
                    fxo_table2_0[value18]);
                condition4 = (condition3 ? 1 : false && condition2 ? -1 : 0) == 0;
            }
        }
    }
    else
    {
        blended14 = lerp(product37 / dotProduct8, ratio4, factor3);
        blended15 = lerp(product38 / dotProduct8, ratio5, factor3);
        blended16 = lerp(product39 / dotProduct8, ratio6, factor3);
        blended17 = lerp(product40 / dotProduct8, ratio7, factor3);

        bool condition5 = blended16 < blended15;
        uint value23 = blended17 < blended15 ? 1u : 3u;
        uint value24 = blended17 < blended16 ? 2u : 3u;
        uint value25 = blended15 < blended14 ? (blended16 < blended14 ? (blended17 < blended14 ? 0u : 3u) : value24)
            : condition5 ? value23 : value24;
        float dotProduct9 = dot(float4(blended14, blended15, blended16, blended17), fxo_table2_0[value25]);

        condition6 = 0.0 < dotProduct9;
        value26 = condition6 ? value25 : 0u;
        sum31 = albedoHeightArraySample1.xyz * blended17
            + (albedoHeightArraySample.xyz * blended16
            + (albedoHeightArraySample2.xyz * blended14 + albedoHeightArraySample3.xyz * blended15));

        bool condition9;
        float albedoHeightArrayW;

        if (BlockLayersCount == 2)
        {
            blended10 = lerp(product22 / dotProduct8, ratio8, factor3);
            blended11 = lerp(product23 / dotProduct8, ratio9, factor3);
            blended12 = lerp(product24 / dotProduct8, ratio10, factor3);
            blended13 = lerp(product25 / dotProduct8, ratio11, factor3);

            bool condition7 = blended12 < blended11;
            uint value27 = blended13 < blended11 ? 1u : 3u;
            uint value28 = blended13 < blended12 ? 2u : 3u;
            uint value29 = blended11 < blended10
                ? (blended12 < blended10 ? (blended13 < blended10 ? 0u : 3u) : value28) : condition7 ? value27
                : value28;

            condition8 = (condition6 ? dotProduct9 : 0.0) < dot(float4(blended10, blended11, blended12, blended13),
                fxo_table2_0[value29]);
            value30 = condition8 ? value29 : value26;
            sum31 = albedoHeightArraySample7.xyz * blended13
                + (albedoHeightArraySample6.xyz * blended12
                + (albedoHeightArraySample5.xyz * blended11 + (albedoHeightArraySample4.xyz * blended10 + sum31)));

            if (BlendMode == 1)
            {
                value26 = value30 + (condition8 ? 4u : 0u);
                condition9 = value26 == 6u;
            }
        }
        else if (BlendMode == 1)
        {
            albedoHeightArrayW = albedoHeightArraySample1.w;
        }

        if (BlendMode == 1)
        {
            if (BlockLayersCount == 2)
            {
                albedoHeightArrayW = value26 == 3u ? albedoHeightArraySample1.w : value26 == 4u
                    ? albedoHeightArraySample4.w : value26 == 5u ? albedoHeightArraySample5.w : condition9
                    ? albedoHeightArraySample6.w : albedoHeightArraySample7.w;
            }

            float value31 = value26 == 2u ? albedoHeightArraySample.w : albedoHeightArrayW;

            product41 = product36 * saturate((value26 == 0u ? albedoHeightArraySample2.w : value26 == 1u
                ? albedoHeightArraySample3.w : value31) * 3.0);
            sum32 = albedoHeightMacroArraySample.xyz * blended17
                + (albedoHeightMacroArraySample1.xyz * blended16
                + (albedoHeightMacroArraySample2.xyz * blended14 + albedoHeightMacroArraySample3.xyz * blended15));

            if (BlockLayersCount == 1)
            {
                sum16 = lerp(sum32, sum31, product41);
            }
        }
    }

    float3 sum33;

    if (BlendMode == 1)
    {
        if (BlockLayersCount == 2)
        {
            if (!ReadDetail)
            {
                sum16 = albedoHeightMacroArraySample7.xyz * ratio11
                    + (albedoHeightMacroArraySample6.xyz * ratio10
                    + (albedoHeightMacroArraySample5.xyz * ratio9
                    + (albedoHeightMacroArraySample4.xyz * ratio8 + sum16)));
            }
            else
            {
                sum16 = lerp(albedoHeightMacroArraySample7.xyz * blended13
                    + (albedoHeightMacroArraySample6.xyz * blended12
                    + (albedoHeightMacroArraySample5.xyz * blended11
                    + (albedoHeightMacroArraySample4.xyz * blended10 + sum32))), sum31, product41);
            }
        }
    }
    else
    {
        bool condition10;

        if (ReadDetail)
        {
            sum17 = (g_blockDataPS[0].blendMacroInfluence[3].x * (factor4 - albedoHeightMacroArraySample.xyz * sum21)
                + sum21 * albedoHeightMacroArraySample.xyz) * blended17
                + (sum24 * blended16 + (sum22 * blended14 + sum23 * blended15));

            if (BlockLayersCount == 2)
            {
                condition10 = (condition8 ? 1 : false && condition6 ? -1 : 0) == 0;
            }
        }
        else if (BlockLayersCount == 2)
        {
            sum17 = blended2 * ratio11
                + (blended3 * ratio10 + (lerp(albedoHeightMacroArraySample5.xyz, factor1,
                g_blockDataPS[1].blendMacroInfluence[1].x) * ratio9
                + (lerp(albedoHeightMacroArraySample4.xyz, saturate(albedoHeightMacroArraySample4.xyz),
                g_blockDataPS[1].blendMacroInfluence[0].x) * ratio8 + sum17)));
        }

        float value32;

        if (BlockLayersCount == 2 && ReadDetail)
        {
            sum17 = (g_blockDataPS[1].blendMacroInfluence[3].x * (factor5 - albedoHeightMacroArraySample7.xyz * sum21)
                + sum21 * albedoHeightMacroArraySample7.xyz) * blended13
                + (sum27 * blended12 + (sum26 * blended11 + (sum25 * blended10 + sum17)));
        }
        else if (BlockLayersCount == 1)
        {
            if (!ReadDetail)
            {
                value32 = dot(float4(albedoHeightMacroArraySample2.w, albedoHeightMacroArraySample3.w,
                    albedoHeightMacroArraySample1.w, albedoHeightMacroArraySample.w), fxo_table2_0[value22]);
            }
            else
            {
                value32 = dot(float4(blended6, blended7, blended8, blended9), fxo_table2_0[value26]);
            }
        }
        else
        {
            value32 = dot(float4(condition4 ? albedoHeightMacroArraySample2.w : albedoHeightMacroArraySample4.w,
                condition4 ? albedoHeightMacroArraySample3.w : albedoHeightMacroArraySample5.w, condition4
                ? albedoHeightMacroArraySample1.w : albedoHeightMacroArraySample6.w, condition4
                ? albedoHeightMacroArraySample.w : albedoHeightMacroArraySample7.w),
                fxo_table2_0[condition3 ? value18 : value22]);
        }

        if (BlockLayersCount == 2 && ReadDetail)
        {
            value32 = dot(float4(condition10 ? blended6 : blended4, condition10 ? blended7 : blended5, condition10
                ? blended8 : lerp(albedoHeightArraySample6.w, albedoHeightMacroArraySample6.w, factor3), condition10
                ? blended9 : lerp(albedoHeightArraySample7.w, albedoHeightMacroArraySample7.w, factor3)),
                fxo_table2_0[value30]);
        }

        sum33 = sum29 * saturate(saturate((g_blendGlobalThreshold - value32) / g_blendGlobalThreshold) + sum19) + sum20
            * sum17;

        if (!ReadDetail)
        {
            output.sv_target0.xyz = sum33;
        }
    }

    if (BlendMode == 1)
    {
        output.sv_target0.xyz = lerp(sum16, globalAlbedoMapSample.xyz, factor2);
    }
    else if (ReadDetail)
    {
        output.sv_target0.xyz = sum31 * product36 + sum33;
    }

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = float4(tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2.zw, 0.0, 0.0)).xyz, 1.0);
    output.sv_target1 = float4(0.5, 0.5, 1.0, 1.0);

    return output;
}

technique FillHolesStencil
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique VirtualTexture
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 255;
            StencilMask = 255;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_blendMode, g_blockLayersCount, g_readDetail);
    }
}

technique VirtualTextureWithMask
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 255;
            StencilMask = 255;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_blendMode, g_blockLayersCount, g_readDetail);
    }
    pass GlobalLoD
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 255;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

