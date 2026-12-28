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
bool g_enableLocalAdaptiveDetalization;
float4 g_hizTextureDRRParams;
float4 g_hizParams;
float4 g_vtTileParams;
float4 g_vtTileParams2;
float4 g_FSQuadWSBound;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection bool g_isWireframe = false : [true, false];
selection int g_anisotropy = 8 : [1, 2, 4, 8];
selection int g_tilesAnisotropy = 8 : [1, 2, 4, 8];
selection int g_blockLayersCount = 1 : [1, 2];
selection bool g_writeDisplacements = false : [true, false];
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
Texture2D g_hizTexture;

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

sampler g_vtAtlasSampler = sampler_state
{
    Texture = g_vtAtlas3Texture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = (g_vtColorPassFilter == 1) ? 1 : (g_vtColorPassFilter == 6) ? 2 : (g_vtColorPassFilter == 7) ? 4 : (g_vtColorPassFilter == 8) ? 8 : 16;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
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
    float2 texcoord2 : TEXCOORD2;
    float2 texcoord4 : TEXCOORD4;
    float4 texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
};

struct VS_INPUT_1
{
    float4 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 sum = (input.position0.xy * 0.5 + 0.5) * g_FSQuadWSBound.zw + g_FSQuadWSBound.xy;

    output.sv_position0 = sum.x * g_viewProjMat[0] + sum.y * g_viewProjMat[2] + g_viewProjMat[3];
    output.texcoord0 = float3(sum.x, 0.0, sum.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);
    float2 sum = transformed.xy - floor(transformed.xy);
    bool2 condition = transformed.zw == saturate(transformed.zw);
    float4 vtFrustum1IndirectionTextureXyzw;

    if (condition.y && condition.x)
    {
        vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, g_vtParams.w - 6.0);
    }
    else
    {
        vtFrustum1IndirectionTextureXyzw = 0.0;
    }

    if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
    {
        float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

        sum = transformed1 - floor(transformed1);
        vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, -2.0);
    }

    float3 value;

    if (int(g_vtParams.w - frac(abs(vtFrustum1IndirectionTextureXyzw.w)) * 16.0) >= 3
        && 0.0 != vtFrustum1IndirectionTextureXyzw.w)
    {
        float factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum1IndirectionTextureXyzw.z)
            * 0.000015259022) * g_vtParams.z * 300000.0);

        value = factor * (tex2Dlod(g_vtAtlasSampler,
            float4(floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas3Params.xy * sum
            + vtFrustum1IndirectionTextureXyzw.xy, 0.0, 0.0)).xyw - 0.5) + 0.5;
    }
    else
    {
        value = 0.5;
    }

    output.sv_target0 = float4(0.0, (value * 2.0 - 1.0) * 0.5 + 0.5);

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum = value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum1 = value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum2 = (value1 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum;
    float sum3 = (value + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum1;
    float sum4 = min(sum2, sum2 * input.texcoord0.x) + sum;
    float sum5 = min(sum3, sum3 * input.texcoord0.y) + sum1;
    float value2 = frac(sum4);
    float value3 = frac(sum5);
    int value4 = int(sum4);
    int value5 = int(sum5);
    int value6 = value4 + 1;
    int value7 = value5 + 1;
    int value8 = 0 + 0;
    float blended = lerp(g_atlasTilesHM.Load(int3(value4 + 0, value7, value8)).x,
        g_atlasTilesHM.Load(int3(value6, value7, value8)).x, value2);
    float blended1 = lerp(lerp(g_atlasTilesHM.Load(int3(value4, value5, 0)).x,
        g_atlasTilesHM.Load(int3(value6, value5 + 0, value8)).x, value2), blended, value3);
    float2 product = input.texcoord0.xy * g_terrainScale;
    float2 sum6 = product.x * g_blockDataVS.worldMatrix[0].xz + product.y * g_blockDataVS.worldMatrix[2].xz
        + g_blockDataVS.worldMatrix[3].xz;
    float4 transformed = mul(float4(float3(sum6.x, blended1, sum6.y), 1.0), g_viewProjMat);

    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum6.x, blended1, sum6.y, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * input.texcoord0.xyxy
        + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = (sum6 * g_terrainDataVS.terrainBoundsSlopeOffset.xy
        + g_terrainDataVS.terrainBoundsSlopeOffset.zw) * float2(1.0, -1.0) + float2(0.0, 1.0);
    output.texcoord4 = input.texcoord0.xy;
    output.texcoord3 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    if (0.0001 >= tex2D(g_holesMapSampler, input.texcoord4).x)
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 sum = min(max(input.texcoord0.xz, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value = min(max(floor(sum * g_atlasDescHM.grid.xy), 0.0), 1.0 / g_atlasDescHM.grid.zw - 1.0);
    float2 sum1 = sum * g_atlasDescHM.grid.xy - value;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value1 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value2 = floor(atlasIndirectHMSample.x - value1 / g_atlasDescHM.grid.z);
    float sum2 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum3 = value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum4 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum2;
    float sum5 = (value1 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum3;
    float sum6 = min(sum4, sum4 * sum1.x) + sum2;
    float sum7 = min(sum5, sum5 * sum1.y) + sum3;
    float value3 = frac(sum6);
    float value4 = frac(sum7);
    int value5 = int(sum6);
    int value6 = int(sum7);
    int value7 = value5 + 1;
    int value8 = value6 + 1;
    int value9 = 0 + 0;
    float blended = lerp(g_atlasTilesHM.Load(int3(value5 + 0, value8, value9)).x,
        g_atlasTilesHM.Load(int3(value7, value8, value9)).x, value3);

    output.sv_target0 = lerp(lerp(g_atlasTilesHM.Load(int3(value5, value6, 0)).x,
        g_atlasTilesHM.Load(int3(value7, value6 + 0, value9)).x, value3), blended, value4);

    return output;
}

static const float4 fxo_table5_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT_1 input, uniform int BlendMode, uniform int BlockLayersCount, uniform bool ReadDetail,
    uniform bool WriteDisplacements)
{
    PS_OUTPUT_1 output;
    float2 product = tex2D(g_blendMapSampler0Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.yx;
    float2 product1 = tex2D(g_blendMapSampler1Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.wz;
    float dotProduct = dot(float4(product.yx, product1.yx), float4(1.0, 1.0, 1.0, 1.0));
    float2 product4 = input.texcoord0.xz * 0.5;
    float2 gradientX = ddx(product4);
    float2 gradientY = ddy(product4);
    float dotProduct1 = dot(gradientX, gradientX);
    float dotProduct3 = dot(gradientY, gradientY);
    float value;

    if (BlendMode == 0 && (!ReadDetail || BlockLayersCount == 2 && !WriteDisplacements) || BlendMode == 1 && ReadDetail)
    {
        value = max(dotProduct1, dotProduct3);
    }
    else
    {
        value = max(dotProduct3, dotProduct1);
    }

    float factor = saturate(lerp(g_vtTileParams.z, min(value, 1.0), g_vtTileParams2.w)
        * (g_vtTileParams2.w * (g_vtTileParams.z - 1.0) + 1.0) + g_vtTileParams2.y);
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2, 0.0, 0.0));
    float sum6 = dot(g_blockDataPS[0].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
    float sum7 = 0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
    float sum8 = dot(g_blockDataPS[0].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
    float sum9 = 0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
    float sum10 = g_tileBorderSize.z * frac(sum8 * 0.125) + g_tileBorderSize.x;
    float sum11 = g_tileBorderSize.w * frac(sum9 * 0.125) + g_tileBorderSize.y;
    float sum12 = g_tileBorderSize.z * frac(sum6 * 0.125) + g_tileBorderSize.x;
    float sum13 = g_tileBorderSize.w * frac(sum7 * 0.125) + g_tileBorderSize.y;
    float4 albedoHeightMacroArraySample = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(sum12, sum13, g_blockDataPS[0].layerIndex.z), g_vtTileParams.y);
    float sum14 = dot(g_blockDataPS[0].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
    float sum15 = 0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
    float sum16 = dot(g_blockDataPS[0].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
    float sum17 = 0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
    float sum18 = g_tileBorderSize.z * frac(sum16 * 0.125) + g_tileBorderSize.x;
    float sum19 = g_tileBorderSize.w * frac(sum17 * 0.125) + g_tileBorderSize.y;
    float sum20 = g_tileBorderSize.z * frac(sum14 * 0.125) + g_tileBorderSize.x;
    float sum21 = g_tileBorderSize.w * frac(sum15 * 0.125) + g_tileBorderSize.y;
    float4 albedoHeightMacroArraySample1 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(sum20, sum21, g_blockDataPS[0].layerIndex.x), g_vtTileParams.y);
    float4 albedoHeightMacroArraySample2 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(sum18, sum19, g_blockDataPS[0].layerIndex.y), g_vtTileParams.y);
    float4 albedoHeightMacroArraySample3 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(sum10, sum11, g_blockDataPS[0].layerIndex.w), g_vtTileParams.y);
    float sum39 = g_tileBorderSize.z * frac(sum8) + g_tileBorderSize.x;
    float sum40 = g_tileBorderSize.w * frac(sum9) + g_tileBorderSize.y;
    float sum41 = g_tileBorderSize.z * frac(sum6) + g_tileBorderSize.x;
    float sum42 = g_tileBorderSize.w * frac(sum7) + g_tileBorderSize.y;
    float sum43 = g_tileBorderSize.z * frac(sum16) + g_tileBorderSize.x;
    float sum44 = g_tileBorderSize.w * frac(sum17) + g_tileBorderSize.y;
    float sum45 = g_tileBorderSize.z * frac(sum14) + g_tileBorderSize.x;
    float sum46 = g_tileBorderSize.w * frac(sum15) + g_tileBorderSize.y;
    float3 gradientX2 = ddx(input.texcoord0.xyz);
    float3 gradientY2 = ddy(input.texcoord0.xyz);
    float3 sum47 = gradientX2 * gradientY2.yzx - gradientX2.yzx * gradientY2;
    float3 sum48 = sum47 * gradientX2 - gradientX2.zxy * sum47.yzx;
    float3 sum49 = gradientY2 * sum47.zxy - gradientY2.yzx * sum47.yzx;
    float2 sum50 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float value6 = sqrt(1.0 - min(dot(sum50.yx, sum50.yx), 1.0));
    float value7 = max(max(value6 - 0.99, 0.0) * 100.0, 0.6);
    float4 albedoHeightArraySample = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(sum45, sum46, g_blockDataPS[0].layerIndex.x), g_vtTileParams.x);
    float4 albedoHeightArraySample1 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(sum43, sum44, g_blockDataPS[0].layerIndex.y), g_vtTileParams.x);
    float4 albedoHeightArraySample2 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(sum41, sum42, g_blockDataPS[0].layerIndex.z), g_vtTileParams.x);
    float4 albedoHeightArraySample3 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(sum39, sum40, g_blockDataPS[0].layerIndex.w), g_vtTileParams.x);
    float dotProduct8 = dot(float4(albedoHeightArraySample.w, albedoHeightArraySample1.w, albedoHeightArraySample2.w,
        albedoHeightArraySample3.w), float4(product.yx, product1.yx));

    output.sv_target2.xzw = 0.0;

    float product16, product17, product18, product19;
    float2 product2, ratio2, product3, ratio3;
    float3 blended2, blended3, factor3;
    float4 albedoHeightMacroArraySample4, albedoHeightMacroArraySample5, albedoHeightMacroArraySample6,
        albedoHeightMacroArraySample7, albedoHeightArraySample4, albedoHeightArraySample5, albedoHeightArraySample6,
        albedoHeightArraySample7;

    if (BlockLayersCount == 2)
    {
        product2 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        product3 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;
        dotProduct += dot(float4(product2.yx, product3.yx), float4(1.0, 1.0, 1.0, 1.0));
        ratio2 = product2 / dotProduct;
        ratio3 = product3 / dotProduct;

        float sum24 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum25 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum26 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum27 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float product7 = sum24 * 0.125;
        float product8 = sum26 * 0.125;

        albedoHeightMacroArraySample4 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(product7) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum25 * 0.125)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), g_vtTileParams.y);
        albedoHeightMacroArraySample5 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(product8) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum27 * 0.125)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), g_vtTileParams.y);

        float sum28 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum29 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum30 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum31 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float product10 = sum28 * 0.125;
        float product11 = sum30 * 0.125;

        albedoHeightMacroArraySample6 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(product10) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum29 * 0.125)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z), g_vtTileParams.y);
        albedoHeightMacroArraySample7 = g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(product11) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum31 * 0.125)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w), g_vtTileParams.y);
        product16 = max(albedoHeightMacroArraySample4.w, 0.003921569) * ratio2.y;
        product17 = max(albedoHeightMacroArraySample5.w, 0.003921569) * ratio2.x;
        product18 = max(albedoHeightMacroArraySample6.w, 0.003921569) * ratio3.y;
        product19 = max(albedoHeightMacroArraySample7.w, 0.003921569) * ratio3.x;
        albedoHeightArraySample4 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum24) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum25)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), g_vtTileParams.x);
        albedoHeightArraySample5 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum26) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum27)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), g_vtTileParams.x);
        albedoHeightArraySample6 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum28) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum29)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z), g_vtTileParams.x);
        albedoHeightArraySample7 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum30) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum31)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w), g_vtTileParams.x);

        if (BlendMode == 0 && !ReadDetail)
        {
            blended2 = lerp(albedoHeightMacroArraySample7.xyz, saturate(albedoHeightMacroArraySample7.xyz),
                g_blockDataPS[1].blendMacroInfluence[3].x);
            blended3 = lerp(albedoHeightMacroArraySample6.xyz, saturate(albedoHeightMacroArraySample6.xyz),
                g_blockDataPS[1].blendMacroInfluence[2].x);
            factor3 = saturate(albedoHeightMacroArraySample5.xyz);
        }
    }

    float factor1, sum1, sum2;
    float3 blended, blended1, factor2;

    if (BlendMode == 0 || ReadDetail)
    {
        float2 product5 = input.texcoord0.xz * 16.0;
        float2 gradientX1 = ddx(product5);
        float2 gradientY1 = ddy(product5);
        float dotProduct2 = dot(gradientX1, gradientX1);
        float dotProduct4 = dot(gradientY1, gradientY1);
        float value1;

        if (BlockLayersCount == 1 && BlendMode == 0 || !ReadDetail)
        {
            value1 = max(dotProduct4, dotProduct2);
        }
        else
        {
            value1 = max(dotProduct2, dotProduct4);
        }

        factor1 = saturate(lerp(g_vtTileParams.w, pow(min(value1, 1.0), 0.25), g_vtTileParams2.w)
            * (g_vtTileParams2.w * (g_vtTileParams.w - 1.0) + 1.0) + g_vtTileParams2.x);
        sum2 = 1.0 - factor;

        if (BlendMode == 0)
        {
            sum1 = factor1 * g_vtTileParams2.z + factor;

            if (!ReadDetail)
            {
                blended = lerp(albedoHeightMacroArraySample.xyz, saturate(albedoHeightMacroArraySample.xyz),
                    g_blockDataPS[0].blendMacroInfluence[2].x);
                blended1 = lerp(albedoHeightMacroArraySample1.xyz, saturate(albedoHeightMacroArraySample1.xyz),
                    g_blockDataPS[0].blendMacroInfluence[0].x);
                factor2 = saturate(albedoHeightMacroArraySample2.xyz);
            }
        }
    }

    float2 ratio = product / dotProduct;
    float2 ratio1 = product1 / dotProduct;
    float product12 = ratio.y * max(albedoHeightMacroArraySample1.w, 0.003921569);
    float product13 = ratio.x * max(albedoHeightMacroArraySample2.w, 0.003921569);
    float product14 = ratio1.y * max(albedoHeightMacroArraySample.w, 0.003921569);
    float product15 = ratio1.x * max(albedoHeightMacroArraySample3.w, 0.003921569);
    float dotProduct5 = dot(float4(product12, product13, product14, product15), float4(1.0, 1.0, 1.0, 1.0));

    if (BlockLayersCount == 2)
    {
        dotProduct8 += dot(float4(albedoHeightArraySample4.w, albedoHeightArraySample5.w, albedoHeightArraySample6.w,
            albedoHeightArraySample7.w), float4(product2.yx, product3.yx));
    }

    float factor4 = saturate((g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w) - dotProduct8 * 0.4);

    output.sv_target1.z = value7 * factor4;

    float albedoHeightMacroArrayW2, blended4, albedoHeightMacroArrayW, albedoHeightMacroArrayW1,
        albedoHeightMacroArrayW3, blended5;
    float3 sum5;

    if (BlendMode == 0)
    {
        float3 sum = g_blockDataPS[0].tileMacroColor[3].xyz * ratio1.x
            + (g_blockDataPS[0].tileMacroColor[2].xyz * ratio1.y
            + (g_blockDataPS[0].tileMacroColor[0].xyz * ratio.y + ratio.x * g_blockDataPS[0].tileMacroColor[1].xyz));

        if (BlockLayersCount == 2)
        {
            sum = g_blockDataPS[1].tileMacroColor[3].xyz * ratio3.x
                + (g_blockDataPS[1].tileMacroColor[2].xyz * ratio3.y
                + (g_blockDataPS[1].tileMacroColor[1].xyz * ratio2.x
                + (g_blockDataPS[1].tileMacroColor[0].xyz * ratio2.y + sum)));
        }

        sum5 = globalAlbedoMapSample.xyz - sum2 * sum * g_vtTileParams2.z;

        if (ReadDetail)
        {
            albedoHeightMacroArrayW = lerp(albedoHeightArraySample.w, albedoHeightMacroArraySample1.w, factor1);
            albedoHeightMacroArrayW1 = lerp(albedoHeightArraySample1.w, albedoHeightMacroArraySample2.w, factor1);
            albedoHeightMacroArrayW2 = lerp(albedoHeightArraySample2.w, albedoHeightMacroArraySample.w, factor1);
            albedoHeightMacroArrayW3 = lerp(albedoHeightArraySample3.w, albedoHeightMacroArraySample3.w, factor1);

            if (BlockLayersCount == 2)
            {
                blended4 = lerp(albedoHeightArraySample4.w, albedoHeightMacroArraySample4.w, factor1);
                blended5 = lerp(albedoHeightArraySample5.w, albedoHeightMacroArraySample5.w, factor1);
            }
        }
    }

    float sum4, product6, product20, product22, value10, product21, product25, product27, product23, product26,
        product28, value11, value13, value15;
    float3 sum22, sum23, product9, sum32, sum33, sum34, sum36, sum37, product24, sum52;

    if (ReadDetail)
    {
        float sum3 = 1.0 - factor1;

        sum4 = 1.0 - sum3 * sum2;
        product6 = sum2 * sum3;

        float value8 = max(albedoHeightArraySample.w, 0.003921569);
        float value9 = max(albedoHeightArraySample1.w, 0.003921569);

        product20 = ratio.y * value8;
        product21 = ratio.x * value9;
        product22 = value8 * ratio.y;

        if (BlockLayersCount == 1)
        {
            value10 = product22;
        }
        else
        {
            value10 = product20;
        }

        product23 = value9 * ratio.x;

        if (BlockLayersCount == 1)
        {
            value11 = product23;
        }
        else
        {
            value11 = product21;
        }

        float value12 = max(albedoHeightArraySample2.w, 0.003921569);

        product25 = ratio1.y * value12;
        product26 = value12 * ratio1.y;

        if (BlockLayersCount == 1)
        {
            value13 = product26;
        }
        else
        {
            value13 = product25;
        }

        float value14 = max(albedoHeightArraySample3.w, 0.003921569);

        product27 = ratio1.x * value14;
        product28 = value14 * ratio1.x;

        if (BlockLayersCount == 1)
        {
            value15 = product28;
        }
        else
        {
            value15 = product27;
        }

        if (BlendMode == 0)
        {
            sum22 = g_blockDataPS[0].blendMacroInfluence[0].x
                * (saturate(albedoHeightMacroArraySample1.xyz - g_blockDataPS[0].tileColor[0].xyz * product6)
                - albedoHeightMacroArraySample1.xyz * sum4) + sum4 * albedoHeightMacroArraySample1.xyz;
            sum23 = g_blockDataPS[0].blendMacroInfluence[1].x
                * (saturate(albedoHeightMacroArraySample2.xyz - g_blockDataPS[0].tileColor[1].xyz * product6)
                - albedoHeightMacroArraySample2.xyz * sum4) + sum4 * albedoHeightMacroArraySample2.xyz;
            sum37 = g_blockDataPS[0].blendMacroInfluence[3].x
                * (saturate(albedoHeightMacroArraySample3.xyz - g_blockDataPS[0].tileColor[3].xyz * product6)
                - albedoHeightMacroArraySample3.xyz * sum4) + sum4 * albedoHeightMacroArraySample3.xyz;
            product24 = sum4 * albedoHeightMacroArraySample.xyz;
            sum52 = albedoHeightMacroArraySample.xyz - g_blockDataPS[0].tileColor[2].xyz * product6;

            if (BlockLayersCount == 2)
            {
                product9 = sum4 * albedoHeightMacroArraySample4.xyz;
                sum32 = g_blockDataPS[1].blendMacroInfluence[3].x
                    * (saturate(albedoHeightMacroArraySample7.xyz - g_blockDataPS[1].tileColor[3].xyz * product6)
                    - albedoHeightMacroArraySample7.xyz * sum4) + sum4 * albedoHeightMacroArraySample7.xyz;
                sum33 = g_blockDataPS[1].blendMacroInfluence[2].x
                    * (saturate(albedoHeightMacroArraySample6.xyz - g_blockDataPS[1].tileColor[2].xyz * product6)
                    - albedoHeightMacroArraySample6.xyz * sum4) + sum4 * albedoHeightMacroArraySample6.xyz;
                sum34 = g_blockDataPS[1].blendMacroInfluence[1].x
                    * (saturate(albedoHeightMacroArraySample5.xyz - g_blockDataPS[1].tileColor[1].xyz * product6)
                    - albedoHeightMacroArraySample5.xyz * sum4) + sum4 * albedoHeightMacroArraySample5.xyz;
                sum36 = albedoHeightMacroArraySample4.xyz - g_blockDataPS[1].tileColor[0].xyz * product6;
            }
        }
    }

    float ratio8, sum55, value20, value19, value18, ratio9, ratio10, ratio11;

    if (BlockLayersCount == 2)
    {
        dotProduct5 += dot(float4(product16, product17, product18, product19), float4(1.0, 1.0, 1.0, 1.0));
        ratio8 = product16 / dotProduct5;
        ratio9 = product17 / dotProduct5;
        ratio10 = product18 / dotProduct5;
        ratio11 = product19 / dotProduct5;

        if (WriteDisplacements)
        {
            float power2 = pow(albedoHeightMacroArraySample6.w, g_blockDataPS[1].macroDisplacement[2].z);
            float power3 = pow(albedoHeightMacroArraySample5.w, g_blockDataPS[1].macroDisplacement[1].z);
            float power4 = pow(albedoHeightMacroArraySample4.w, g_blockDataPS[1].macroDisplacement[0].z);

            sum55 = min(pow(albedoHeightMacroArraySample7.w, g_blockDataPS[1].macroDisplacement[3].z), 1.0)
                * g_blockDataPS[1].macroDisplacement[3].x + g_blockDataPS[1].macroDisplacement[3].y
                + (min(pow(albedoHeightArraySample7.w, g_blockDataPS[1].microDisplacement[3].z), 1.0)
                * g_blockDataPS[1].microDisplacement[3].x + g_blockDataPS[1].microDisplacement[3].y);
            value18 = max(min(power4, 1.0) * g_blockDataPS[1].macroDisplacement[0].x
                + g_blockDataPS[1].macroDisplacement[0].y
                + (min(pow(albedoHeightArraySample4.w, g_blockDataPS[1].microDisplacement[0].z), 1.0)
                * g_blockDataPS[1].microDisplacement[0].x + g_blockDataPS[1].microDisplacement[0].y), -1.0);
            value19 = max(min(power3, 1.0) * g_blockDataPS[1].macroDisplacement[1].x
                + g_blockDataPS[1].macroDisplacement[1].y
                + (min(pow(albedoHeightArraySample5.w, g_blockDataPS[1].microDisplacement[1].z), 1.0)
                * g_blockDataPS[1].microDisplacement[1].x + g_blockDataPS[1].microDisplacement[1].y), -1.0);
            value20 = max(min(power2, 1.0) * g_blockDataPS[1].macroDisplacement[2].x
                + g_blockDataPS[1].macroDisplacement[2].y
                + (min(pow(albedoHeightArraySample6.w, g_blockDataPS[1].microDisplacement[2].z), 1.0)
                * g_blockDataPS[1].microDisplacement[2].x + g_blockDataPS[1].microDisplacement[2].y), -1.0);
        }
    }

    float dotProduct7, sum56;
    float2 sum51;

    if (WriteDisplacements)
    {
        float power = pow(albedoHeightMacroArraySample1.w, g_blockDataPS[0].macroDisplacement[0].z);
        float power1 = pow(albedoHeightMacroArraySample2.w, g_blockDataPS[0].macroDisplacement[1].z);

        sum51 = sum50 * 0.5 + 0.5;

        float sum53 = min(pow(albedoHeightMacroArraySample.w, g_blockDataPS[0].macroDisplacement[2].z), 1.0)
            * g_blockDataPS[0].macroDisplacement[2].x + g_blockDataPS[0].macroDisplacement[2].y
            + (min(pow(albedoHeightArraySample2.w, g_blockDataPS[0].microDisplacement[2].z), 1.0)
            * g_blockDataPS[0].microDisplacement[2].x + g_blockDataPS[0].microDisplacement[2].y);
        float sum54 = min(pow(albedoHeightMacroArraySample3.w, g_blockDataPS[0].macroDisplacement[3].z), 1.0)
            * g_blockDataPS[0].macroDisplacement[3].x + g_blockDataPS[0].macroDisplacement[3].y
            + (min(pow(albedoHeightArraySample3.w, g_blockDataPS[0].microDisplacement[3].z), 1.0)
            * g_blockDataPS[0].microDisplacement[3].x + g_blockDataPS[0].microDisplacement[3].y);
        float value16 = max(min(power, 1.0) * g_blockDataPS[0].macroDisplacement[0].x
            + g_blockDataPS[0].macroDisplacement[0].y
            + (min(pow(albedoHeightArraySample.w, g_blockDataPS[0].microDisplacement[0].z), 1.0)
            * g_blockDataPS[0].microDisplacement[0].x + g_blockDataPS[0].microDisplacement[0].y), -1.0);
        float value17 = max(min(power1, 1.0) * g_blockDataPS[0].macroDisplacement[1].x
            + g_blockDataPS[0].macroDisplacement[1].y
            + (min(pow(albedoHeightArraySample1.w, g_blockDataPS[0].microDisplacement[1].z), 1.0)
            * g_blockDataPS[0].microDisplacement[1].x + g_blockDataPS[0].microDisplacement[1].y), -1.0);

        dotProduct7 = dot(float4(min(value16, 1.0), min(value17, 1.0), min(max(sum53, -1.0), 1.0),
            min(max(sum54, -1.0), 1.0)), float4(ratio.yx, ratio1.yx));

        if (BlockLayersCount == 2)
        {
            dotProduct7 += dot(float4(min(value18, 1.0), min(value19, 1.0), min(value20, 1.0),
                min(max(sum55, -1.0), 1.0)), float4(ratio2.yx, ratio3.yx));
        }

        sum56 = 0.8 - factor4 * value7;
    }

    float ratio4 = product12 / dotProduct5;
    float ratio5 = product13 / dotProduct5;
    float ratio6 = product14 / dotProduct5;
    float ratio7 = product15 / dotProduct5;
    float value5;

    if (!ReadDetail)
    {
        value5 = g_vtTileParams.y;
    }
    else
    {
        value5 = max(g_vtTileParams.y - product6 * g_vtTileParams.y, g_vtTileParams.y);
    }

    if (WriteDisplacements)
    {
        output.sv_target3.xyw = float3(sum51.yx, (min(max(dotProduct7 * max(sum56, 0.0) * 1.25, -1.0), 1.0) + 1.0)
            * 0.5);
    }
    else
    {
        output.sv_target3.xyw = 0.5;
    }

    bool condition1, condition9;
    float dotProduct6, blended8, blended10, dotProduct10, blended6, blended7, blended9, blended11, blended12, blended13;
    float3 sum38, sum57, sum35;
    uint value33, value27;

    if (!ReadDetail)
    {
        if (BlendMode == 1)
        {
            sum35 = albedoHeightMacroArraySample3.xyz * ratio7
                + (albedoHeightMacroArraySample.xyz * ratio6
                + (albedoHeightMacroArraySample1.xyz * ratio4 + albedoHeightMacroArraySample2.xyz * ratio5));
        }

        bool condition = ratio6 < ratio5;
        uint value2 = ratio7 < ratio5 ? 1u : 3u;
        uint value3 = ratio7 < ratio6 ? 2u : 3u;
        uint value4 = ratio5 < ratio4 ? (ratio6 < ratio4 ? (ratio7 < ratio4 ? 0u : 3u) : value3) : condition ? value2
            : value3;

        dotProduct6 = dot(float4(ratio4, ratio5, ratio6, ratio7), fxo_table5_0[value4]);
        condition1 = 0.0 < dotProduct6;
        value27 = condition1 ? value4 : 0u;

        if (BlendMode == 0)
        {
            sum38 = lerp(albedoHeightMacroArraySample3.xyz, saturate(albedoHeightMacroArraySample3.xyz),
                g_blockDataPS[0].blendMacroInfluence[3].x) * ratio7
                + (blended * ratio6 + (blended1 * ratio4
                + lerp(albedoHeightMacroArraySample2.xyz, factor2, g_blockDataPS[0].blendMacroInfluence[1].x)
                * ratio5));

            if (BlockLayersCount == 1)
            {
                albedoHeightMacroArrayW = albedoHeightMacroArraySample1.w;
                albedoHeightMacroArrayW1 = albedoHeightMacroArraySample2.w;
                albedoHeightMacroArrayW2 = albedoHeightMacroArraySample.w;
                albedoHeightMacroArrayW3 = albedoHeightMacroArraySample3.w;
            }
        }
    }
    else
    {
        float value26, product31, product33, product32, product34;

        if (BlockLayersCount == 2)
        {
            float value21 = max(albedoHeightArraySample4.w, 0.003921569);
            float value22 = max(albedoHeightArraySample5.w, 0.003921569);
            float value23 = max(ratio2.x * value22, ratio2.y * value21);
            float value24 = max(albedoHeightArraySample6.w, 0.003921569);
            float product29 = ratio3.y * value24;
            float value25 = max(albedoHeightArraySample7.w, 0.003921569);
            float product30 = ratio3.x * value25;

            value26 = max(max(max(max(product28, product26), max(product23, product22)), 0.0),
                max(max(product30, product29), value23));
            product31 = max(value21 * ratio2.y - value26 + 0.05, 0.0) * ratio2.y;
            product32 = max(value22 * ratio2.x - value26 + 0.05, 0.0) * ratio2.x;
            product33 = max(value24 * ratio3.y - value26 + 0.05, 0.0) * ratio3.y;
            product34 = max(value25 * ratio3.x - value26 + 0.05, 0.0) * ratio3.x;
        }
        else
        {
            value26 = max(max(max(product27, product25), max(product21, product20)), 0.0);
        }

        float product35 = ratio.y * max(value10 + 0.05 - value26, 0.0);
        float product36 = ratio.x * max(value11 + 0.05 - value26, 0.0);
        float product37 = ratio1.y * max(value13 + 0.05 - value26, 0.0);
        float product38 = ratio1.x * max(value15 + 0.05 - value26, 0.0);
        float dotProduct9 = dot(float4(product35, product36, product37, product38), float4(1.0, 1.0, 1.0, 1.0));

        if (BlockLayersCount == 2)
        {
            dotProduct9 += dot(float4(product31, product32, product33, product34), float4(1.0, 1.0, 1.0, 1.0));
            blended10 = lerp(product31 / dotProduct9, ratio8, factor1);
            blended11 = lerp(product32 / dotProduct9, ratio9, factor1);

            bool condition5 = blended11 < blended10;

            blended12 = lerp(product33 / dotProduct9, ratio10, factor1);

            bool condition6 = blended12 < blended11;
            bool condition7 = blended12 < blended10;

            blended13 = lerp(product34 / dotProduct9, ratio11, factor1);

            uint value32 = blended13 < blended12 ? 2u : 3u;

            value33 = condition5 ? (condition7 ? (blended13 < blended10 ? 0u : 3u) : value32) : condition6
                ? (blended13 < blended11 ? 1u : 3u) : value32;
        }

        blended6 = lerp(product35 / dotProduct9, ratio4, factor1);
        blended7 = lerp(product36 / dotProduct9, ratio5, factor1);
        blended8 = lerp(product37 / dotProduct9, ratio6, factor1);
        blended9 = lerp(product38 / dotProduct9, ratio7, factor1);
        sum57 = albedoHeightArraySample3.xyz * blended9
            + (albedoHeightArraySample2.xyz * blended8
            + (albedoHeightArraySample.xyz * blended6 + blended7 * albedoHeightArraySample1.xyz));

        bool condition8 = blended8 < blended7;
        uint value34 = blended9 < blended7 ? 1u : 3u;
        uint value35 = blended9 < blended8 ? 2u : 3u;
        uint value36 = blended7 < blended6 ? (blended8 < blended6 ? (blended9 < blended6 ? 0u : 3u) : value35)
            : condition8 ? value34 : value35;

        dotProduct10 = dot(float4(blended6, blended7, blended8, blended9), fxo_table5_0[value36]);
        condition9 = 0.0 < dotProduct10;
        value27 = condition9 ? value36 : 0u;

        if (BlendMode == 0)
        {
            sum38 = sum37 * blended9
                + ((g_blockDataPS[0].blendMacroInfluence[2].x
                * (saturate(sum52) - albedoHeightMacroArraySample.xyz * sum4) + product24) * blended8
                + (sum22 * blended6 + sum23 * blended7));
        }
    }

    bool condition4, condition3;
    uint value31;

    if (BlockLayersCount == 2)
    {
        if (BlendMode == 0)
        {
            if (!ReadDetail)
            {
                sum38 = blended2 * ratio11
                    + (blended3 * ratio10 + (lerp(albedoHeightMacroArraySample5.xyz, factor3,
                    g_blockDataPS[1].blendMacroInfluence[1].x) * ratio9
                    + (lerp(albedoHeightMacroArraySample4.xyz, saturate(albedoHeightMacroArraySample4.xyz),
                    g_blockDataPS[1].blendMacroInfluence[0].x) * ratio8 + sum38)));
            }
            else
            {
                sum38 = sum32 * blended13
                    + (sum33 * blended12 + (sum34 * blended11
                    + ((g_blockDataPS[1].blendMacroInfluence[0].x
                    * (saturate(sum36) - albedoHeightMacroArraySample4.xyz * sum4) + product9) * blended10 + sum38)));
            }
        }

        if (!ReadDetail)
        {
            bool condition2 = ratio10 < ratio9;
            uint value28 = ratio11 < ratio9 ? 1u : 3u;
            uint value29 = ratio11 < ratio10 ? 2u : 3u;
            uint value30 = ratio9 < ratio8 ? (ratio10 < ratio8 ? (ratio11 < ratio8 ? 0u : 3u) : value29) : condition2
                ? value28 : value29;

            condition3 = (condition1 ? dotProduct6 : 0.0) < dot(float4(ratio8, ratio9, ratio10, ratio11),
                fxo_table5_0[value30]);
            value31 = condition3 ? value30 : value27;

            if (BlendMode == 0)
            {
                condition4 = (condition3 ? 1 : false && condition1 ? -1 : 0) == 0;
            }
        }
    }

    float3 sum58;

    if (BlendMode == 1 && ReadDetail)
    {
        sum58 = albedoHeightMacroArraySample3.xyz * blended9
            + (albedoHeightMacroArraySample.xyz * blended8
            + (albedoHeightMacroArraySample1.xyz * blended6 + albedoHeightMacroArraySample2.xyz * blended7));
    }

    bool condition10, condition12, condition13, condition16;
    bool2 condition11;
    float sum59, sum65, sum67, product39, macroDisplacement1, macroDisplacement2, macroDisplacement, sum61, sum60,
        sum69, sum68, product41, product40, sum62, sum70, product42, sum66, sum63, sum64;
    float2 blended14, blended16;
    uint value38, value40, value44;

    if (BlockLayersCount == 1)
    {
        condition13 = value27 == 1u;
        condition16 = value27 != 0u;

        if (WriteDisplacements)
        {
            macroDisplacement = g_blockDataPS[0].macroDisplacement[value27].y;
            macroDisplacement2 = g_blockDataPS[0].macroDisplacement[value27].w;

            if (ReadDetail)
            {
                blended16 = lerp(float2(macroDisplacement, macroDisplacement2),
                    g_blockDataPS[0].microDisplacement[value27].yw, product6);
            }
        }
    }
    else
    {
        if (ReadDetail)
        {
            condition3 = (condition9 ? dotProduct10 : 0.0) < dot(float4(blended10, blended11, blended12, blended13),
                fxo_table5_0[value33]);
            value31 = condition3 ? value33 : value27;
            sum57 = albedoHeightArraySample7.xyz * blended13
                + (albedoHeightArraySample6.xyz * blended12
                + (albedoHeightArraySample5.xyz * blended11 + (albedoHeightArraySample4.xyz * blended10 + sum57)));

            if (BlendMode == 1)
            {
                value38 = value31 + (condition3 ? 4u : 0u);
                condition10 = value38 == 6u;
            }
        }

        uint value37 = condition3 ? 30u : 0u;
        uint value41 = value37 + 1u;

        sum59 = dot(g_blockDataPS[0].layerUProjection[value37].xyz, input.texcoord0.xyz) + 0.5;
        sum60 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value37].xyz, input.texcoord0.xyz) * 1.0;
        sum61 = dot(g_blockDataPS[0].layerUProjection[value41].xyz, input.texcoord0.xyz) + 0.5;
        sum62 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value41].xyz, input.texcoord0.xyz) * 1.0;
        sum63 = g_tileBorderSize.z * frac(sum59 * 0.125) + g_tileBorderSize.x;
        sum64 = g_tileBorderSize.w * frac(sum60 * 0.125) + g_tileBorderSize.y;
        sum65 = g_tileBorderSize.z * frac(sum61 * 0.125) + g_tileBorderSize.x;
        sum66 = g_tileBorderSize.w * frac(sum62 * 0.125) + g_tileBorderSize.y;

        uint value42 = value37 + 2u;
        uint value43 = value37 + 3u;

        sum67 = dot(g_blockDataPS[0].layerUProjection[value42].xyz, input.texcoord0.xyz) + 0.5;
        sum68 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value42].xyz, input.texcoord0.xyz) * 1.0;
        sum69 = dot(g_blockDataPS[0].layerUProjection[value43].xyz, input.texcoord0.xyz) + 0.5;
        sum70 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value43].xyz, input.texcoord0.xyz) * 1.0;
        product39 = sum67 * 0.125;
        product40 = sum68 * 0.125;
        product41 = sum69 * 0.125;
        product42 = sum70 * 0.125;
        condition11 = value31 == uint2(1u, 2u);
        condition12 = value31 != 0u;
        value44 = value37 / 30u;

        if (ReadDetail || WriteDisplacements)
        {
            value40 = value31 + value37;

            if (WriteDisplacements)
            {
                macroDisplacement = g_blockDataPS[0].macroDisplacement[value40].y;
                macroDisplacement1 = g_blockDataPS[0].macroDisplacement[value40].w;

                if (ReadDetail)
                {
                    blended14 = lerp(float2(macroDisplacement, macroDisplacement1),
                        g_blockDataPS[0].microDisplacement[value40].yw, product6);
                }
            }
        }
    }

    float value50, value55;

    if (WriteDisplacements)
    {
        if (BlockLayersCount == 1)
        {
            value50 = g_blockDataPS[0].macroDisplacement[value27].x;
        }
        else
        {
            value50 = g_blockDataPS[0].macroDisplacement[value40].x;
        }

        if (ReadDetail)
        {
            if (BlockLayersCount == 1)
            {
                macroDisplacement = blended16.x;
            }
            else
            {
                macroDisplacement = blended14.x;
            }

            if (BlockLayersCount == 1)
            {
                value55 = g_blockDataPS[0].microDisplacement[value27].x;
            }
            else
            {
                value55 = g_blockDataPS[0].microDisplacement[value40].x;
            }
        }
    }

    float albedoHeightArrayW, blended15, value72;
    uint value39;

    if (ReadDetail)
    {
        float value51;

        if (BlockLayersCount == 1)
        {
            value51 = g_blockDataPS[0].blendMacroInfluence[value27].y;
        }
        else
        {
            value51 = g_blockDataPS[0].blendMacroInfluence[value40].y;
        }

        blended15 = lerp(min(1.0, value51), 1.0, sum4);

        if (BlockLayersCount == 1)
        {
            value72 = g_blockDataPS[0].blendMacroInfluence[value27].z;
        }
        else
        {
            value72 = g_blockDataPS[0].blendMacroInfluence[value40].z;
        }

        if (BlendMode == 1)
        {
            if (BlockLayersCount == 1)
            {
                value38 = value27;
                albedoHeightArrayW = albedoHeightArraySample3.w;
            }
            else
            {
                albedoHeightArrayW = value38 == 3u ? albedoHeightArraySample3.w : value38 == 4u
                    ? albedoHeightArraySample4.w : value38 == 5u ? albedoHeightArraySample5.w : condition10
                    ? albedoHeightArraySample6.w : albedoHeightArraySample7.w;
                condition13 = value38 == 1u;
                value39 = value38;
            }
        }
    }

    if (BlockLayersCount == 1)
    {
        value39 = value27;
    }

    bool condition14;
    float product43;

    if (BlockLayersCount == 1 || BlendMode == 1 && ReadDetail)
    {
        condition14 = value39 == 2u;

        if (BlendMode == 1 && ReadDetail)
        {
            product43 = saturate((value38 == 0u ? albedoHeightArraySample.w : condition13 ? albedoHeightArraySample1.w
                : condition14 ? albedoHeightArraySample2.w : albedoHeightArrayW) * 3.0) * product6;

            if (BlockLayersCount == 1)
            {
                sum35 = lerp(sum58, sum57, product43);
            }
        }
    }
    else if (BlendMode == 1)
    {
        sum35 = albedoHeightMacroArraySample7.xyz * ratio11
            + (albedoHeightMacroArraySample6.xyz * ratio10
            + (albedoHeightMacroArraySample5.xyz * ratio9 + (albedoHeightMacroArraySample4.xyz * ratio8 + sum35)));
    }

    bool condition15;
    float value45;

    if (BlockLayersCount == 2)
    {
        if (ReadDetail)
        {
            if (BlendMode == 1)
            {
                sum35 = lerp(albedoHeightMacroArraySample7.xyz * blended13
                    + (albedoHeightMacroArraySample6.xyz * blended12
                    + (albedoHeightMacroArraySample5.xyz * blended11
                    + (albedoHeightMacroArraySample4.xyz * blended10 + sum58))), sum57, product43);
            }
            else
            {
                condition15 = (condition3 ? 1 : false && condition9 ? -1 : 0) == 0;
            }
        }
    }
    else if (BlendMode == 0)
    {
        value45 = dot(float4(albedoHeightMacroArrayW, albedoHeightMacroArrayW1, albedoHeightMacroArrayW2,
            albedoHeightMacroArrayW3), fxo_table5_0[value27]);
    }

    float value71;
    float3 sum83;

    if (BlendMode == 0)
    {
        if (BlockLayersCount == 2)
        {
            if (!ReadDetail)
            {
                value45 = dot(float4(condition4 ? albedoHeightMacroArraySample1.w : albedoHeightMacroArraySample4.w,
                    condition4 ? albedoHeightMacroArraySample2.w : albedoHeightMacroArraySample5.w, condition4
                    ? albedoHeightMacroArraySample.w : albedoHeightMacroArraySample6.w, condition4
                    ? albedoHeightMacroArraySample3.w : albedoHeightMacroArraySample7.w), fxo_table5_0[value31]);
            }
            else
            {
                value45 = dot(float4(condition15 ? albedoHeightMacroArrayW : blended4, condition15
                    ? albedoHeightMacroArrayW1 : blended5, condition15 ? albedoHeightMacroArrayW2
                    : lerp(albedoHeightArraySample6.w, albedoHeightMacroArraySample6.w, factor1), condition15
                    ? albedoHeightMacroArrayW3
                    : lerp(albedoHeightArraySample7.w, albedoHeightMacroArraySample7.w, factor1)),
                    fxo_table5_0[value31]);
            }
        }

        sum83 = sum5 * saturate(saturate((g_blendGlobalThreshold - value45) / g_blendGlobalThreshold) + sum1) + sum2
            * sum38;

        if (ReadDetail)
        {
            if (BlockLayersCount == 1)
            {
                value71 = g_blockDataPS[0].tileColor[value27].w;
            }
            else
            {
                value71 = g_blockDataPS[0].tileColor[value40].w;
            }
        }
    }

    float value46;

    if (BlockLayersCount == 1)
    {
        value46 = condition16 ? (condition13 ? sum18 : condition14 ? sum12 : sum10) : sum20;
    }
    else
    {
        value46 = condition12 ? (condition11.x ? sum65 : condition11.y ? g_tileBorderSize.z * frac(product39)
            + g_tileBorderSize.x : g_tileBorderSize.z * frac(product41) + g_tileBorderSize.x) : sum63;
    }

    float value47;

    if (BlockLayersCount == 1)
    {
        value47 = condition16 ? (condition13 ? sum19 : condition14 ? sum13 : sum11) : sum21;
    }
    else
    {
        value47 = condition12 ? (condition11.x ? sum66 : condition11.y ? g_tileBorderSize.w * frac(product40)
            + g_tileBorderSize.y : g_tileBorderSize.w * frac(product42) + g_tileBorderSize.y) : sum64;
    }

    float value48;

    if (BlockLayersCount == 1)
    {
        value48 = condition16 ? (condition13 ? g_blockDataPS[0].layerIndex.y : condition14
            ? g_blockDataPS[0].layerIndex.z : g_blockDataPS[0].layerIndex.w) : g_blockDataPS[0].layerIndex.x;
    }
    else
    {
        value48 = condition12 ? (condition11.x ? g_blockDataPS[value44].layerIndex.y : condition11.y
            ? g_blockDataPS[value44].layerIndex.z : g_blockDataPS[value44].layerIndex.w)
            : g_blockDataPS[value44].layerIndex.x;
    }

    float4 normalGlossMacroArraySample = g_normalGlossMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(value46, value47, value48), value5);
    float2 sum71 = normalGlossMacroArraySample.yw * 2.0 - 1.0;
    float value49 = sqrt(1.0 - min(dot(sum71.yx, sum71.yx), 1.0));
    float value59;

    if (BlockLayersCount == 1)
    {
        value59 = condition16 ? (condition13 ? ddx(sum16) : condition14 ? ddx(sum6) : ddx(sum8)) : ddx(sum14);
    }
    else
    {
        value59 = condition12 ? (condition11.x ? ddx(sum61) : condition11.y ? ddx(sum67) : ddx(sum69)) : ddx(sum59);
    }

    float product45 = value59 * 0.125;
    float value60;

    if (BlockLayersCount == 1)
    {
        value60 = condition16 ? (condition13 ? ddx(sum17) : condition14 ? ddx(sum7) : ddx(sum9)) : ddx(sum15);
    }
    else
    {
        value60 = condition12 ? (condition11.x ? ddx(sum62) : condition11.y ? ddx(sum68) : ddx(sum70)) : ddx(sum60);
    }

    float product46 = value60 * 0.125;
    float value61;

    if (BlockLayersCount == 1)
    {
        value61 = condition16 ? (condition13 ? ddy(sum16) : condition14 ? ddy(sum6) : ddy(sum8)) : ddy(sum14);
    }
    else
    {
        value61 = condition12 ? (condition11.x ? ddy(sum61) : condition11.y ? ddy(sum67) : ddy(sum69)) : ddy(sum59);
    }

    float value62;

    if (BlockLayersCount == 1)
    {
        value62 = condition16 ? (condition13 ? ddy(sum17) : condition14 ? ddy(sum7) : ddy(sum9)) : ddy(sum15);
    }
    else
    {
        value62 = condition12 ? (condition11.x ? ddy(sum62) : condition11.y ? ddy(sum68) : ddy(sum70)) : ddy(sum60);
    }

    float product47 = value61 * 0.125;
    float value63;

    if (BlockLayersCount == 1 || ReadDetail)
    {
        value63 = product47;
    }
    else
    {
        value63 = product45;
    }

    float value64;

    if (BlockLayersCount == 1 || ReadDetail)
    {
        value64 = product45;
    }
    else
    {
        value64 = product47;
    }

    float product48 = value62 * 0.125;
    float value65;

    if (BlockLayersCount == 1 || ReadDetail)
    {
        value65 = product48;
    }
    else
    {
        value65 = product46;
    }

    float value66;

    if (BlockLayersCount == 1 || ReadDetail)
    {
        value66 = product46;
    }
    else
    {
        value66 = product48;
    }

    float sum80 = value64 * g_screen.x + value63 * g_screen.x;
    float sum81 = value66 * g_screen.y + value65 * g_screen.y;
    bool condition17 = 50000.0 < dot(float2(sum80, sum81), float2(sum80, sum81));
    float3 direction4 = normalize(product45 * sum49.yzx + product47 * sum48.zxy);
    float3 direction5 = normalize(-(product46 * sum49.yzx + product48 * sum48.zxy));

    if (WriteDisplacements)
    {
        output.sv_target0.w = macroDisplacement * 0.5 + 0.5;
    }
    else
    {
        output.sv_target0.w = 0.5;
        output.sv_target3.z = 1.0;
    }

    if (WriteDisplacements)
    {
        if (BlockLayersCount == 1)
        {
            if (!ReadDetail)
            {
                output.sv_target3.z = macroDisplacement2;
            }
            else
            {
                output.sv_target3.z = blended16.y;
            }
        }
        else if (!ReadDetail)
        {
            output.sv_target3.z = macroDisplacement1;
        }
        else
        {
            output.sv_target3.z = blended14.y;
        }
    }

    if (BlendMode == 0 && !ReadDetail)
    {
        output.sv_target0.xyz = sum83;
    }
    else if (BlendMode == 1)
    {
        output.sv_target0.xyz = lerp(sum35, globalAlbedoMapSample.xyz, factor);
    }
    else
    {
        output.sv_target0.xyz = sum57 * product6 + sum83;
    }

    float2 sum72;
    float3 direction;

    if (!WriteDisplacements)
    {
        sum72 = normalGlossMacroArraySample.yw * 2.0 - 1.0;
    }
    else
    {
        direction = normalize(float3((value50 * g_tessDisplaceDist + 1.0) * sum71.yx, value49));
        sum72 = direction.xy + -0.0;
    }

    float value58;
    float2 sum79, blended17;

    if (ReadDetail)
    {
        float sum74, value52, sum76, sum77, sum75;

        if (BlockLayersCount == 2)
        {
            sum74 = g_tileBorderSize.z * frac(sum59) + g_tileBorderSize.x;
            sum75 = g_tileBorderSize.w * frac(sum60) + g_tileBorderSize.y;
            sum76 = g_tileBorderSize.z * frac(sum61) + g_tileBorderSize.x;
            sum77 = g_tileBorderSize.w * frac(sum62) + g_tileBorderSize.y;
        }
        else
        {
            value52 = condition16 ? (condition13 ? sum43 : condition14 ? sum41 : sum39) : sum45;
        }

        float value53;

        if (BlockLayersCount == 2)
        {
            value52 = condition12 ? (condition11.x ? sum76 : condition11.y ? g_tileBorderSize.z * frac(sum67)
                + g_tileBorderSize.x : g_tileBorderSize.z * frac(sum69) + g_tileBorderSize.x) : sum74;
        }
        else
        {
            value53 = condition16 ? (condition13 ? sum44 : condition14 ? sum42 : sum40) : sum46;
        }

        if (BlockLayersCount == 2)
        {
            value53 = condition12 ? (condition11.x ? sum77 : condition11.y ? g_tileBorderSize.w * frac(sum68)
                + g_tileBorderSize.y : g_tileBorderSize.w * frac(sum70) + g_tileBorderSize.y) : sum75;
        }

        float4 normalGlossArraySample = g_normalGlossArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(value52, value53, value48), g_vtTileParams.x);
        float2 sum78 = normalGlossArraySample.yw * 2.0 - 1.0;
        float value54 = sqrt(1.0 - min(dot(sum78.yx, sum78.yx), 1.0));
        float value73;

        if (BlendMode == 0)
        {
            value73 = saturate((normalGlossMacroArraySample.x - value71) * value72 + normalGlossArraySample.x);
        }
        else
        {
            value73 = max(normalGlossMacroArraySample.x * value72, normalGlossArraySample.x);
        }

        blended17 = lerp(float2(value73, min(normalGlossMacroArraySample.z, normalGlossArraySample.z)),
            normalGlossMacroArraySample.xz, factor1);

        float value56;
        float2 value57;
        float3 direction1;

        if (WriteDisplacements)
        {
            float2 product44 = (value55 * g_tessDisplaceDist + 1.0) * sum78;

            value56 = rsqrt(dot(float3(product44.yx, value54), float3(product44.yx, value54)));
            direction1 = normalize(float3(product44.yx, value54));
            value57 = factor1 * (0.0 - product44 * value56) + direction1.yx;
        }
        else
        {
            value57 = lerp(sum78.yx, 0.0, factor1);
        }

        if (WriteDisplacements)
        {
            value58 = factor1 * (1.0 - value54 * value56) + direction1.z;
        }
        else
        {
            value58 = lerp(value54, 1.0, factor1);
        }

        sum79 = blended15 * sum72 + 0.0 + value57.yx;

        if (!WriteDisplacements)
        {
            sum79 = sum79.yx;
        }
    }
    else if (!WriteDisplacements)
    {
        sum72 = sum72.yx;
    }

    if (WriteDisplacements)
    {
        value49 = direction.z;
    }

    float sum73 = value49 - 1.0;

    if (!ReadDetail)
    {
        output.sv_target1.x = normalGlossMacroArraySample.z;
    }
    else
    {
        output.sv_target1.x = blended17.y;
        output.sv_target2.y = blended17.x;
    }

    float3 direction2;

    if (!ReadDetail)
    {
        output.sv_target2.y = normalGlossMacroArraySample.x;
    }
    else
    {
        direction2 = normalize(float3(sum79, (blended15 * sum73 + 1.0) * value58));
    }

    float value67;
    float3 direction3;

    if (!ReadDetail)
    {
        direction3 = normalize(float3(sum72 + 0.0, sum73 + 1.0));
        value67 = dot(direction3, float3(direction4.z, direction5.z, sum50.x));
    }
    else
    {
        value67 = dot(direction2, float3(direction4.z, direction5.z, sum50.x));
    }

    float value68;

    if (!ReadDetail)
    {
        value68 = dot(direction3.zxy, float3(sum50.y, direction4.x, direction5.x));
    }
    else
    {
        value68 = dot(direction2.zxy, float3(sum50.y, direction4.x, direction5.x));
    }

    float value69;

    if (!ReadDetail && (BlendMode == 0 || BlockLayersCount == 1 || WriteDisplacements))
    {
        value69 = dot(direction3, float3(direction4.y, direction5.y, value6));
    }
    else if (ReadDetail)
    {
        value69 = dot(direction2, float3(direction4.y, direction5.y, value6));
    }
    else
    {
        value69 = dot(direction3.xzy, float3(direction4.y, value6, direction5.y));
    }

    float2 value70 = condition17 ? sum50 : float2(value67, value68);
    float3 direction6 = normalize(float3(value70.y, condition17 ? value6 : value69, value70.x));
    bool condition18 = dot(direction6.xz, direction6.xz) == 0.0;
    float2 direction7 = normalize(direction6.xz);

    if (BlockLayersCount == 1)
    {
        direction7 = condition18 ? 0.0 : direction7;
    }

    float2 sum82 = sqrt(saturate(0.5 - direction6.y * 0.5)) * direction7 * 0.5 + 0.5;

    if (BlockLayersCount == 1)
    {
        output.sv_target1.yw = sum82.yx;
    }
    else
    {
        output.sv_target1.yw = condition18 ? 0.5 : sum82.yx;
    }

    return output;
}

PS_OUTPUT_1 fxo_entry6(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = float4(tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2, 0.0, 0.0)).xyz, 0.5);
    output.sv_target1 = float4(0.0, 0.5, 0.0, 0.5);
    output.sv_target2 = 0.0;
    output.sv_target3 = float4(0.5, 0.5, 0.0, 0.5);

    return output;
}

technique DisplacementInfo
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
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = GREEN | BLUE | ALPHA;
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique TerrainHeight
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
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALPHA;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4();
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
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry5(g_blendMode, g_blockLayersCount, g_readDetail, g_writeDisplacements);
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
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry5(g_blendMode, g_blockLayersCount, g_readDetail, g_writeDisplacements);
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
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

