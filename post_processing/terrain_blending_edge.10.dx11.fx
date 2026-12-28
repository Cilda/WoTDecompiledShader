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
bool g_zoomEnabled;
float g_terrainBlendingHeight;
float g_disabledBlendHeight;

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
selection bool g_vtUseSlowAndFastCaches = true : [false, true];
selection bool g_vtSingleIndirectionTex = false : [false, true];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_isWireframe = false : [true, false];
selection int g_anisotropy = 8 : [1, 2, 4, 8];
selection int g_tilesAnisotropy = 8 : [1, 2, 4, 8];
selection uint g_cascadesMipBias = 0 : [0, 1, 2];
selection bool g_tesselationEnabled = false : [false, true];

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
SamplerState g_vtAtlasSamplerShift_shared {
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

sampler g_globalDirtNormalSmlSampler = sampler_state
{
    Texture = g_staticDirtNormalMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool TesselationEnabled, uniform int VtColorPassFilter,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    bool2 condition = ratio.xz < g_vtSpaceSize.xy || g_vtSpaceSize.zw < ratio.xz;

    if (condition.y || condition.x)
    {
        discard;
    }

    float value = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w * 255.0);
    float value1 = value >= 128.0 ? value - 128.0 : value;
    bool condition1 = value1 >= 64.0;
    float value2 = condition1 ? value1 - 64.0 : value1;
    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;

    if (value3 - float(int(value3) / 8) * 8.0 == 5.0)
    {
        discard;
    }

    float3 gradientX = ddx(ratio);
    float3 gradientY = ddy(ratio);
    float3 direction = normalize(gradientX.yzx * gradientY.zxy - gradientX.zxy * gradientY.yzx);
    float value4 = condition1 ? g_terrainBlendingHeight : g_disabledBlendHeight;
    float3 product1 = direction * direction;
    float4 staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler, ratio.xz);
    float4 staticDirtNormalMapSample1 = tex2D(g_globalDirtNormalSmlSampler, ratio.xy);
    float2 sum = min(max(ratio.xz, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value5 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum * g_atlasDescHM.grid.xy), 0.0));
    float2 sum1 = sum * g_atlasDescHM.grid.xy - value5;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value5 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value6 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value7 = floor(atlasIndirectHMSample.x - value6 / g_atlasDescHM.grid.z);
    float sum2 = value7 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum3 = value6 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum4 = (value7 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum2;
    float sum5 = (value6 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum3;
    float sum6 = min(sum4, sum1.x * sum4) + sum2;
    float sum7 = min(sum5, sum1.y * sum5) + sum3;
    float value8 = frac(sum6);
    float value9 = frac(sum7);
    int value10 = int(sum6);
    int value11 = int(sum7);
    float4 atlasTilesHMSample = g_atlasTilesHM.Load(int3(value10, value11, 0));
    int value12 = value10 + 1;
    int value13 = 0 + 0;
    float4 atlasTilesHMSample1 = g_atlasTilesHM.Load(int3(value12, value11 + 0, value13));
    int value14 = value10 + 0;
    int value15 = value11 + 1;
    float blended = lerp(lerp(atlasTilesHMSample.x, atlasTilesHMSample1.x, value8),
        lerp(g_atlasTilesHM.Load(int3(value14, value15, value13)).x,
        g_atlasTilesHM.Load(int3(value12, value15, value13)).x, value8), value9);
    float sum11 = direction.x + 0.0001;
    float value18 = rsqrt(dot(float2(sum11, direction.z), float2(sum11, direction.z + 0.0)));
    float sum13 = 1.0 - abs(direction.y) * abs(direction.y);

    if (TesselationEnabled)
    {
        float4 transformed1 = mul(float4(ratio, 1.0), g_vtFrustum1IndirectionTexMat);
        float2 sum8 = transformed1.xy - floor(transformed1.xy);
        bool2 condition2 = saturate(transformed1.zw) == transformed1.zw;
        float4 vtFrustum1IndirectionTextureXyzw;

        if (condition2.y && condition2.x)
        {
            vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum8, g_vtParams.w - 6.0);
        }
        else
        {
            vtFrustum1IndirectionTextureXyzw = 0.0;
        }

        if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
        {
            float2 transformed2 = mul(float4(ratio, 1.0), g_vtFrustum0IndirectionTexMat).xy;

            sum8 = transformed2 - floor(transformed2);
            vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum8, -2.0);
        }

        float value16;

        if (int(g_vtParams.w - frac(abs(vtFrustum1IndirectionTextureXyzw.w)) * 16.0) >= 3
            && 0.0 != vtFrustum1IndirectionTextureXyzw.w)
        {
            float factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum1IndirectionTextureXyzw.z)
                * 0.000015259022) * g_vtParams.z * 300000.0);

            value16 = factor * (g_vtAtlas3Texture.SampleLevel(g_vtAtlasSampler_shared,
                floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas3Params.xy * sum8
                + vtFrustum1IndirectionTextureXyzw.xy, 0.0).w - 0.5) + 0.5;
        }
        else
        {
            value16 = 0.5;
        }

        float sum9 = lerp(value16, 0.5, saturate(length(ratio - g_cameraPos.xyz) / g_vtDisplacementDistance)) * 2.0
            - 1.0;
        float value17 = g_tessZoomThresholdAndScale.x < sum9
            ? lerp(g_tessZoomThresholdAndScale.x, sum9, g_tessZoomThresholdAndScale.z) : sum9;

        blended += g_zoomEnabled
            ? (value17 < g_tessZoomThresholdAndScale.y
            ? lerp(g_tessZoomThresholdAndScale.y, value17, g_tessZoomThresholdAndScale.w) : value17) : sum9;
    }

    float factor1 = saturate((value4 + (blended - ratio.y)) / value4);
    float sum10 = (factor1 - 0.5) * 2.0
        + (tex2D(g_globalDirtNormalSmlSampler, ratio.zy).w * product1.x
        + (staticDirtNormalMapSample.w * product1.y + product1.z * staticDirtNormalMapSample1.w));

    if (sum10 < 0.0001)
    {
        discard;
    }

    float sum12 = 1.0 - factor1;
    float sum14 = ratio.x - value4 * (sum12 * (value18 * sum11)) * sum13;
    float sum15 = value4 * (sum12 * -0.0) * sum13 + ratio.y;
    float sum16 = ratio.z - value4 * (sum12 * (value18 * direction.z)) * sum13;
    float product11 = (condition1 ? 1.0 : max((1.0 - abs(direction.y)) * value4, 0.7)) * sum10;

    output.sv_target1.w = product11;

    bool2 condition3;
    float dotProduct, dotProduct1, dotProduct2, dotProduct3;
    float2 sum17, gradientX1, gradientY1, sum18;

    if (VtSingleIndirectionTex)
    {
        float2 transformed3 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_vtFrustum0IndirectionTexMat).xy;

        sum17 = transformed3 - floor(transformed3);

        float2 product2 = transformed3 * g_vtFrustum0Params.x;

        gradientX1 = ddx(product2);
        gradientY1 = ddy(product2);
        dotProduct = dot(gradientX1, gradientX1);
        dotProduct1 = dot(gradientY1, gradientY1);
    }
    else
    {
        float4 transformed4 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_vtFrustum1IndirectionTexMat);

        sum18 = transformed4.xy - floor(transformed4.xy);

        float2 product3 = transformed4.xy * g_vtFrustum1Params.x;

        gradientX1 = ddx(product3);
        gradientY1 = ddy(product3);
        dotProduct2 = dot(gradientX1, gradientX1);
        dotProduct3 = dot(gradientY1, gradientY1);
        condition3 = saturate(transformed4.zw) == transformed4.zw;
    }

    float2 sum20;

    if (VtColorPassFilter != 1 && !VtUseSlowAndFastCaches)
    {
        sum20 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5) * float2(1.06, 0.138)
            + float2(0.164, 0.839);
    }

    float value20;

    if (VtColorPassFilter != 1 && !VtSingleIndirectionTex)
    {
        value20 = log2(min(dotProduct2, dotProduct3));
    }
    else if (VtColorPassFilter != 1)
    {
        value20 = log2(min(dotProduct1, dotProduct));
    }

    float value19;

    if (!VtSingleIndirectionTex)
    {
        value19 = log2(max(dotProduct2, dotProduct3));
    }
    else
    {
        value19 = log2(max(dotProduct1, dotProduct));
    }

    float sum19 = max(value19 * 0.5, 0.0);

    if (VtColorPassFilter != 1)
    {
        sum19 -= min(sum19 - max(value20 * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0 : VtColorPassFilter == 7 ? 2.0
            : VtColorPassFilter == 8 ? 3.0 : 4.0);
    }

    float value22, value24, value25;
    float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw1;

    if (!VtSingleIndirectionTex)
    {
        if (condition3.y && condition3.x && sum19 < g_vtFrustum1Params.y)
        {
            float value23 = floor(sum19);

            vtFrustum1IndirectionTextureXyzw1 = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum18, value23);
        }
        else
        {
            vtFrustum1IndirectionTextureXyzw1 = 0.0;
        }

        if (vtFrustum1IndirectionTextureXyzw1.w == 0.0)
        {
            float2 transformed5 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_vtFrustum0IndirectionTexMat).xy;

            sum18 = transformed5 - floor(transformed5);
            vtFrustum1IndirectionTextureXyzw1 = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum18, floor(sum19 - g_vtFrustum1Params.y));
        }

        value22 = frac(abs(vtFrustum1IndirectionTextureXyzw1.w));

        if (!VtUseSlowAndFastCaches)
        {
            value25 = floor(abs(vtFrustum1IndirectionTextureXyzw1.w));
        }
    }
    else
    {
        float value21 = floor(sum19);

        vtFrustum0IndirectionTextureSample = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum17, value21);
        value22 = frac(abs(vtFrustum0IndirectionTextureSample.w));

        if (!VtUseSlowAndFastCaches)
        {
            value24 = floor(abs(vtFrustum0IndirectionTextureSample.w));
        }
    }

    float product4;
    float2 product6, product7, product9, product10;

    if (VtColorPassFilter != 1)
    {
        product4 = value22 * 16.0;

        if (!VtUseSlowAndFastCaches)
        {
            float value27 = exp2(-product4);
            float4 product5 = value27 * g_vtAtlas0Params.xyxy * sum20.xxyy;

            product6 = gradientX1 * product5.xy;
            product7 = gradientY1 * product5.zw;

            float4 product8 = value27 * g_vtAtlas1Params.xyxy * sum20.xxyy;

            product9 = gradientX1 * product8.xy;
            product10 = gradientY1 * product8.zw;
        }
    }

    float2 value26, value28;

    if (!VtUseSlowAndFastCaches)
    {
        if (!VtSingleIndirectionTex)
        {
            value26 = value25 * g_vtAtlas0Params.xy * sum18 + vtFrustum1IndirectionTextureXyzw1.xy;
        }
        else
        {
            value26 = value24 * g_vtAtlas0Params.xy * sum17 + vtFrustum0IndirectionTextureSample.xy;
        }

        if (!VtSingleIndirectionTex)
        {
            value28 = value25 * g_vtAtlas1Params.xy * sum18 + vtFrustum1IndirectionTextureXyzw1.xy;
        }
        else
        {
            value28 = value24 * g_vtAtlas1Params.xy * sum17 + vtFrustum0IndirectionTextureSample.xy;
        }
    }

    float vtFrustum0IndirectionTextureZ;

    if (!VtSingleIndirectionTex)
    {
        vtFrustum0IndirectionTextureZ = vtFrustum1IndirectionTextureXyzw1.z;
    }
    else
    {
        vtFrustum0IndirectionTextureZ = vtFrustum0IndirectionTextureSample.z;
    }

    float factor2 = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
        * g_vtParams.y * g_vtParams.z);
    float value39;
    float2 vtAtlas1TextureYw;
    float3 vtSlowCacheAtlas0TextureXyz, vtSlowCacheAtlas0TextureXyz1;

    if (VtUseSlowAndFastCaches)
    {
        if (VtSingleIndirectionTex)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value29 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value30 = min(1.0 - factor2 + max(sum19 - value22 * 16.0, 0.0), 1.0);

                vtSlowCacheAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value29
                    * g_vtSlowCacheAtlas0Params.xy * sum17 + vtFrustum0IndirectionTextureSample.xy, value30).xyz;
                vtAtlas1TextureYw = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value29
                    * g_vtSlowCacheAtlas1Params.xy * sum17 + vtFrustum0IndirectionTextureSample.xy, value30).yw;
            }
            else
            {
                float value31 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum21 = value31 * g_vtAtlas0Params.xy * sum17 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum23 = value31 * g_vtAtlas1Params.xy * sum17 + vtFrustum0IndirectionTextureSample.xy;
                float value33;
                float2 product13, product14, product16, product17;

                if (VtColorPassFilter != 1)
                {
                    float value32 = exp2(-product4);
                    float2 sum22 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                        * float2(1.06, 0.138) + float2(0.164, 0.839);
                    float4 product12 = value32 * g_vtAtlas0Params.xyxy * sum22.xxyy;

                    product13 = gradientX1 * product12.xy;
                    product14 = gradientY1 * product12.zw;

                    float4 product15 = value32 * g_vtAtlas1Params.xyxy * sum22.xxyy;

                    product16 = gradientX1 * product15.xy;
                    product17 = gradientY1 * product15.zw;
                }
                else
                {
                    value33 = min(1.0 - factor2 + max(sum19 - value22 * 16.0, 0.0), 1.0);
                    vtSlowCacheAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum21,
                        value33).xyz;
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas0TextureXyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared,
                        sum21, product13, product14).xyz,
                        g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum21, product13, product14).xyz,
                        factor2);
                }
                else
                {
                    vtAtlas1TextureYw = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum23, value33).yw;
                }

                if (VtColorPassFilter != 1)
                {
                    vtAtlas1TextureYw = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum23,
                        product16, product17).yw,
                        g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum23, product16, product17).yw, factor2);
                }
            }
        }
        else if (vtFrustum1IndirectionTextureXyzw1.w < 0.0)
        {
            float value34 = floor(abs(vtFrustum1IndirectionTextureXyzw1.w));
            float value35 = min(1.0 - factor2 + max(sum19 - value22 * 16.0, 0.0), 1.0);

            vtSlowCacheAtlas0TextureXyz1 = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value34
                * g_vtSlowCacheAtlas0Params.xy * sum18 + vtFrustum1IndirectionTextureXyzw1.xy, value35).xyz;
            vtAtlas1TextureYw = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value34
                * g_vtSlowCacheAtlas1Params.xy * sum18 + vtFrustum1IndirectionTextureXyzw1.xy, value35).yw;
        }
        else
        {
            float value36 = floor(abs(vtFrustum1IndirectionTextureXyzw1.w));
            float2 sum24 = value36 * g_vtAtlas0Params.xy * sum18 + vtFrustum1IndirectionTextureXyzw1.xy;
            float2 sum26 = value36 * g_vtAtlas1Params.xy * sum18 + vtFrustum1IndirectionTextureXyzw1.xy;
            float value38;
            float2 product19, product20, product22, product23;

            if (VtColorPassFilter != 1)
            {
                float value37 = exp2(-product4);
                float2 sum25 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                    * float2(1.06, 0.138) + float2(0.164, 0.839);
                float4 product18 = value37 * g_vtAtlas0Params.xyxy * sum25.xxyy;

                product19 = gradientX1 * product18.xy;
                product20 = gradientY1 * product18.zw;

                float4 product21 = value37 * g_vtAtlas1Params.xyxy * sum25.xxyy;

                product22 = gradientX1 * product21.xy;
                product23 = gradientY1 * product21.zw;
            }
            else
            {
                value38 = min(1.0 - factor2 + max(sum19 - value22 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas0TextureXyz1 = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum24,
                    value38).xyz;
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas0TextureXyz1 = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum24,
                    product19, product20).xyz,
                    g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum24, product19, product20).xyz, factor2);
            }
            else
            {
                vtAtlas1TextureYw = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum26, value38).yw;
            }

            if (VtColorPassFilter != 1)
            {
                vtAtlas1TextureYw = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum26, product22,
                    product23).yw, g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum26, product22,
                    product23).yw, factor2);
            }
        }
    }
    else if (VtColorPassFilter == 1)
    {
        value39 = min(1.0 - factor2 + max(sum19 - value22 * 16.0, 0.0), 1.0);
        vtAtlas1TextureYw = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value28, value39).yw;
    }
    else
    {
        vtAtlas1TextureYw = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value28, product9,
            product10).yw, g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, value28, product9, product10).yw,
            factor2);
    }

    float2 sum27 = vtAtlas1TextureYw * 2.0 - 1.0;
    float dotProduct4 = dot(float3(sum27.yx, 1.0), float3(-sum27.yx, 1.0));
    float2 sum28 = sqrt(max(dotProduct4, 0.0001)) * sum27 * 2.0 + 0.0;

    output.sv_target0 = float4(normalize(float3(sum28.y, dotProduct4 * 2.0 - 1.0, sum28.x)) * 0.5 + 0.5, product11);

    if (!VtUseSlowAndFastCaches)
    {
        if (VtColorPassFilter == 1)
        {
            output.sv_target1.xyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value26, value39).xyz;
        }
        else
        {
            output.sv_target1.xyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value26, product6,
                product7).xyz, g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, value26, product6, product7).xyz,
                factor2);
        }
    }
    else if (!VtSingleIndirectionTex)
    {
        output.sv_target1.xyz = vtSlowCacheAtlas0TextureXyz1;
    }
    else
    {
        output.sv_target1.xyz = vtSlowCacheAtlas0TextureXyz;
    }

    return output;
}

technique TerrainBlendingEdge
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 128;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_tesselationEnabled, g_vtColorPassFilter, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
    }
}

