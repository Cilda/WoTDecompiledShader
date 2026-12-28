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
bool g_holeMapDebugView;
float4 g_quadConstants[224];
float4 g_tileCornersWS[4];
float4 g_params;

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
selection uint g_cascadesMipBias = 0 : [0, 1, 2];
selection bool g_heightMapEnabled = false : [false, true];
selection bool g_sharpenEnabled = false : [false, true];
selection bool g_useStencil = true : [false, true];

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
Texture2D g_srcTexture;
Texture2D g_gbChannel0Texture;
Texture2D g_gbChannel1Texture;
Texture2D g_gbChannel2Texture;
Texture2D g_gbChannel3Texture;
Texture2D g_vtChannel0Texture;
Texture2D g_vtChannel1Texture;
Texture2D g_vtChannel2Texture;
Texture2D g_vtChannel3Texture;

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

sampler g_gbChannel0Sampler = sampler_state
{
    Texture = g_gbChannel0Texture;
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

sampler g_gbChannel1Sampler = sampler_state
{
    Texture = g_gbChannel1Texture;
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

sampler g_gbChannel2Sampler = sampler_state
{
    Texture = g_gbChannel2Texture;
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

sampler g_gbChannel3Sampler = sampler_state
{
    Texture = g_gbChannel3Texture;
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

sampler g_srcTextureLinearSampler = sampler_state
{
    Texture = g_srcTexture;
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

sampler g_vtChannel0Sampler = sampler_state
{
    Texture = g_vtChannel0Texture;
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

sampler g_vtChannel1Sampler = sampler_state
{
    Texture = g_vtChannel1Texture;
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

sampler g_vtChannel2Sampler = sampler_state
{
    Texture = g_vtChannel2Texture;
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

sampler g_vtChannel3Sampler = sampler_state
{
    Texture = g_vtChannel3Texture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
};

struct PS_OUTPUT_2
{
    float sv_depth0 : SV_Depth0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
};

struct VS_INPUT_2
{
    float3 position0 : POSITION0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz;
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool SharpenEnabled)
{
    PS_OUTPUT output;
    float4 vtChannel1TextureSample = tex2Dlod(g_vtChannel1Sampler, float4(input.texcoord1, 0.0, 0.0));
    float4 gbChannel0TextureSample = tex2Dlod(g_gbChannel0Sampler, float4(input.texcoord1, 0.0, 0.0));
    float4 vtChannel0TextureSample = tex2Dlod(g_vtChannel0Sampler, float4(input.texcoord1, 0.0, 0.0));
    float3 sum4;
    float4 vtChannel1TextureSample1, vtChannel1TextureSample2, vtChannel1TextureSample3, vtChannel1TextureSample4;

    if (SharpenEnabled)
    {
        float3 sum = input.texcoord1.xyx + float3(0.0015625, 0.0015625, -0.0015625);
        float4 sum1 = gbChannel0TextureSample - tex2Dlod(g_gbChannel0Sampler, float4(sum.xy, 0.0, 0.0)) * 0.25;
        float4 gbChannel0TextureSample1 = tex2Dlod(g_gbChannel0Sampler, float4(sum.zy, 0.0, 0.0));
        float sum2 = input.texcoord1.y - 0.0015625;

        vtChannel1TextureSample1 = tex2Dlod(g_vtChannel1Sampler, float4(float2(sum.x, sum2), 0.0, 0.0));
        vtChannel1TextureSample2 = tex2Dlod(g_vtChannel1Sampler, float4(float2(sum.z, sum2), 0.0, 0.0));

        float4 gbChannel0TextureSample2 = tex2Dlod(g_gbChannel0Sampler, float4(float2(sum.x, sum2), 0.0, 0.0));
        float4 factor = saturate(gbChannel0TextureSample
            + (sum1 - gbChannel0TextureSample1 * 0.25 - gbChannel0TextureSample2 * 0.25
            - tex2Dlod(g_gbChannel0Sampler, float4(float2(sum.z, sum2), 0.0, 0.0)) * 0.25));
        float3 sum3 = vtChannel0TextureSample.xyz - tex2Dlod(g_vtChannel0Sampler, float4(sum.xy, 0.0, 0.0)).xyz * 0.25
            - tex2Dlod(g_vtChannel0Sampler, float4(sum.zy, 0.0, 0.0)).xyz * 0.25;
        float4 vtChannel0TextureSample1 = tex2Dlod(g_vtChannel0Sampler, float4(float2(sum.x, sum2), 0.0, 0.0));

        sum4 = saturate(vtChannel0TextureSample.xyz
            + (sum3 - vtChannel0TextureSample1.xyz * 0.25
            - tex2Dlod(g_vtChannel0Sampler, float4(float2(sum.z, sum2), 0.0, 0.0)).xyz * 0.25)) * factor.w + factor.xyz;
        vtChannel1TextureSample3 = tex2Dlod(g_vtChannel1Sampler, float4(sum.zy, 0.0, 0.0));
        vtChannel1TextureSample4 = tex2Dlod(g_vtChannel1Sampler, float4(sum.xy, 0.0, 0.0));
    }
    else
    {
        sum4 = vtChannel0TextureSample.xyz * gbChannel0TextureSample.w + gbChannel0TextureSample.xyz;
    }

    float value = max(max(sum4.z, sum4.y), sum4.x);
    float3 blended = lerp(sum4, sum4 * 0.23137255 / (max(value, 0.05) + 0.01), 0.23137255);
    float3 vtChannel1TextureXyz;

    if (!SharpenEnabled)
    {
        vtChannel1TextureXyz = vtChannel1TextureSample.xyz;
    }
    else
    {
        vtChannel1TextureXyz = saturate(vtChannel1TextureSample.xyz - vtChannel1TextureSample4.xyz * 0.25
            - vtChannel1TextureSample3.xyz * 0.25 - vtChannel1TextureSample1.xyz * 0.25 - vtChannel1TextureSample2.xyz
            * 0.25 + vtChannel1TextureSample.xyz);
    }

    float2 sum5 = vtChannel1TextureXyz.xy * 2.0 - 1.0;
    float value1 = sqrt(1.0 - min(dot(sum5.yx, sum5.yx), 1.0));
    float dotProduct = dot(g_sh9[2], float4(1.0, value1, sum5.yx));
    float value2 = max(dot(g_sh9[0], float4(1.0, value1, sum5.yx)), 0.0001);
    float value3 = max(dot(g_sh9[1], float4(1.0, value1, sum5.yx)), 0.0001);
    float3 product = vtChannel1TextureXyz.z
        * (saturate(dot(-g_sunLight.m_dir.yzx, float3(value1, sum5.yx))) * g_sunLight.m_color.xyz);

    output.sv_target0 = float4((product.x + value2) * blended.x, (product.y + value3) * blended.y,
        (product.z + max(dotProduct, 0.0001)) * blended.z, 1.0);

    return output;
}

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input, uniform bool HeightMapEnabled, uniform bool SharpenEnabled)
{
    PS_OUTPUT_1 output;
    float4 vtChannel0TextureSample = tex2Dlod(g_vtChannel0Sampler, float4(input.texcoord1, 0.0, 0.0));
    float4 gbChannel2TextureSample = tex2Dlod(g_gbChannel2Sampler, float4(input.texcoord1, 0.0, 0.0));
    float4 gbChannel0TextureSample = tex2Dlod(g_gbChannel0Sampler, float4(input.texcoord1, 0.0, 0.0));
    float4 vtChannel1TextureSample = tex2Dlod(g_vtChannel1Sampler, float4(input.texcoord1, 0.0, 0.0));
    float4 gbChannel1TextureSample = tex2Dlod(g_gbChannel1Sampler, float4(input.texcoord1, 0.0, 0.0));
    float4 vtChannel2TextureSample = tex2Dlod(g_vtChannel2Sampler, float4(input.texcoord1, 0.0, 0.0));
    float vtChannel0TextureW, sum3;
    float3 factor1;
    float4 factor, gbChannel0TextureSample4, factor2, sum6, value, value1;

    if (SharpenEnabled)
    {
        float3 sum = input.texcoord1.xyx + float3(0.0015625, 0.0015625, -0.0015625);
        float4 sum1 = vtChannel0TextureSample - tex2Dlod(g_vtChannel0Sampler, float4(sum.xy, 0.0, 0.0)) * 0.25;
        float4 vtChannel0TextureSample1 = tex2Dlod(g_vtChannel0Sampler, float4(sum.zy, 0.0, 0.0));
        float sum2 = input.texcoord1.y - 0.0015625;
        float4 vtChannel0TextureSample2 = tex2Dlod(g_vtChannel0Sampler, float4(float2(sum.x, sum2), 0.0, 0.0));

        factor = saturate(vtChannel0TextureSample
            + (sum1 - vtChannel0TextureSample1 * 0.25 - vtChannel0TextureSample2 * 0.25
            - tex2Dlod(g_vtChannel0Sampler, float4(float2(sum.z, sum2), 0.0, 0.0)) * 0.25));

        float4 gbChannel0TextureSample1 = tex2Dlod(g_gbChannel0Sampler, float4(sum.xy, 0.0, 0.0));
        float4 gbChannel0TextureSample2 = tex2Dlod(g_gbChannel0Sampler, float4(sum.zy, 0.0, 0.0));
        float4 gbChannel0TextureSample3 = tex2Dlod(g_gbChannel0Sampler, float4(float2(sum.x, sum2), 0.0, 0.0));

        gbChannel0TextureSample4 = tex2Dlod(g_gbChannel0Sampler, float4(float2(sum.z, sum2), 0.0, 0.0));
        factor1 = saturate(gbChannel0TextureSample.xyw
            + (gbChannel0TextureSample.xyw - gbChannel0TextureSample1.xyw * 0.25 - gbChannel0TextureSample2.xyw * 0.25
            - gbChannel0TextureSample3.xyw * 0.25 - gbChannel0TextureSample4.xyw * 0.25));

        float4 vtChannel1TextureSample1 = tex2Dlod(g_vtChannel1Sampler, float4(float2(sum.x, sum2), 0.0, 0.0));
        float4 vtChannel1TextureSample2 = tex2Dlod(g_vtChannel1Sampler, float4(float2(sum.z, sum2), 0.0, 0.0));
        float4 sum5 = gbChannel1TextureSample - tex2Dlod(g_gbChannel1Sampler, float4(sum.xy, 0.0, 0.0)) * 0.25;
        float4 gbChannel1TextureSample1 = tex2Dlod(g_gbChannel1Sampler, float4(sum.zy, 0.0, 0.0));
        float4 gbChannel1TextureSample2 = tex2Dlod(g_gbChannel1Sampler, float4(float2(sum.x, sum2), 0.0, 0.0));

        factor2 = saturate(gbChannel1TextureSample
            + (sum5 - gbChannel1TextureSample1 * 0.25 - gbChannel1TextureSample2 * 0.25
            - tex2Dlod(g_gbChannel1Sampler, float4(float2(sum.z, sum2), 0.0, 0.0)) * 0.25));

        float4 vtChannel1TextureSample3 = tex2Dlod(g_vtChannel1Sampler, float4(sum.zy, 0.0, 0.0));

        sum6 = vtChannel1TextureSample - tex2Dlod(g_vtChannel1Sampler, float4(sum.xy, 0.0, 0.0)) * 0.25
            - vtChannel1TextureSample3 * 0.25 - vtChannel1TextureSample1 * 0.25 - vtChannel1TextureSample2 * 0.25
            + vtChannel1TextureSample;

        if (HeightMapEnabled)
        {
            sum3 = gbChannel0TextureSample.z - gbChannel0TextureSample1.z * 0.25 - gbChannel0TextureSample2.z * 0.25
                - gbChannel0TextureSample3.z * 0.25;
            value = max(sum6, 0.0);
            value1 = min(value, 1.0);
        }
    }
    else if (HeightMapEnabled)
    {
        vtChannel0TextureW = vtChannel0TextureSample.w;
    }

    float vtChannel1TextureZ, vtChannel1TextureZ1, value4;
    float4 vtChannel3TextureSample, gbChannel3TextureSample;

    if (HeightMapEnabled)
    {
        if (SharpenEnabled)
        {
            vtChannel0TextureW = factor.w;
        }
        else
        {
            vtChannel1TextureZ = vtChannel1TextureSample.z;
        }

        if (SharpenEnabled)
        {
            vtChannel1TextureZ = value.z;
        }
        else
        {
            vtChannel1TextureZ1 = vtChannel1TextureSample.z;
        }

        if (SharpenEnabled)
        {
            vtChannel1TextureZ1 = value1.z;
        }

        vtChannel3TextureSample = tex2Dlod(g_vtChannel3Sampler, float4(input.texcoord1, 0.0, 0.0));

        float sum8 = vtChannel3TextureSample.w * 2.0 - 1.0 - (vtChannel0TextureW * 2.0 - 1.0);

        if (!SharpenEnabled)
        {
            value4 = saturate((0.15 - max(gbChannel0TextureSample.z, sum8)) * 6.6666665);
        }
        else
        {
            value4 = max((0.15 - max(saturate(gbChannel0TextureSample.z + (sum3 - gbChannel0TextureSample4.z * 0.25)),
                sum8)) * 6.6666665, 0.0);
        }

        gbChannel3TextureSample = tex2Dlod(g_gbChannel3Sampler, float4(input.texcoord1, 0.0, 0.0));
    }

    float3 vtChannel0TextureXyz;

    if (!SharpenEnabled)
    {
        vtChannel0TextureXyz = vtChannel0TextureSample.xyz;
    }
    else
    {
        vtChannel0TextureXyz = factor.xyz;
    }

    float2 gbChannel0TextureYw;

    if (!SharpenEnabled)
    {
        gbChannel0TextureYw = gbChannel0TextureSample.yw;
    }
    else
    {
        gbChannel0TextureYw = factor1.yz;
    }

    output.sv_target0.xyz = vtChannel0TextureXyz * gbChannel2TextureSample.w + gbChannel2TextureSample.xyz;

    if (!SharpenEnabled)
    {
        output.sv_target0.w = vtChannel0TextureSample.w * gbChannel0TextureSample.w + gbChannel0TextureSample.y;
    }
    else
    {
        output.sv_target0.w = factor.w * factor1.z + factor1.y;
    }

    output.sv_target2 = float4(vtChannel2TextureSample.x, vtChannel2TextureSample.y * gbChannel0TextureYw.y
        + gbChannel0TextureYw.x, vtChannel2TextureSample.zw);

    if (!HeightMapEnabled)
    {
        output.sv_target3 = 0.0;
    }
    else
    {
        output.sv_target3 = float4(vtChannel3TextureSample.xyz, gbChannel3TextureSample.z
            + lerp(vtChannel3TextureSample.w, gbChannel3TextureSample.y, gbChannel3TextureSample.x));
    }

    float dotProduct, dotProduct1;
    float2 sum4, product;
    float3 value2;
    float4 factor3;

    if (!SharpenEnabled)
    {
        sum4 = vtChannel1TextureSample.yw * 2.0 - 1.0;
        dotProduct = dot(float3(sum4.yx, 1.0), float3(-sum4.yx, 1.0));
    }
    else
    {
        if (!HeightMapEnabled)
        {
            factor3 = saturate(sum6);
            value2 = factor3.xyw;
        }
        else
        {
            value2 = value1.xwy;
        }

        float2 sum7 = value2.yz * 2.0 - 1.0;
        float2 value3;

        if (!HeightMapEnabled)
        {
            value3 = sum7;
        }
        else
        {
            value3 = sum7.yx;
        }

        dotProduct1 = dot(float3(value3.yx, 1.0), float3(-value3.yx, 1.0));
        product = ((sqrt(max(dotProduct1, 0.0001)) * sum7 * 2.0 + 0.0) * 0.5 + 0.5) * factor2.w;

        if (HeightMapEnabled)
        {
            product = product.yx;
        }
    }

    if (HeightMapEnabled)
    {
        output.sv_target1.z = lerp(min(vtChannel1TextureZ, 0.6), vtChannel1TextureZ1, value4);
    }
    else if (!SharpenEnabled)
    {
        output.sv_target1.z = vtChannel1TextureSample.z;
    }
    else
    {
        output.sv_target1.z = factor3.z;
    }

    float value5;

    if (!SharpenEnabled)
    {
        value5 = ((dotProduct * 2.0 - 1.0) * 0.5 + 0.5) * gbChannel1TextureSample.w + gbChannel1TextureSample.y;
    }
    else
    {
        value5 = ((dotProduct1 * 2.0 - 1.0) * 0.5 + 0.5) * factor2.w + factor2.y;
    }

    float2 value6;

    if (!SharpenEnabled)
    {
        value6 = ((sqrt(max(dotProduct, 0.0001)) * sum4 * 2.0 + 0.0) * 0.5 + 0.5) * gbChannel1TextureSample.w
            + gbChannel1TextureSample.zx;
    }
    else
    {
        value6 = product + factor2.zx;
    }

    float2 sum9 = value6 * 2.0 - 1.0;
    bool condition = dot(sum9.yx, sum9.yx) == 0.0;
    float2 direction = normalize(sum9.yx);

    if (!SharpenEnabled)
    {
        direction = condition ? 0.0 : direction;
    }

    float2 sum10 = sqrt(saturate(0.5 - (value5 * 2.0 - 1.0) * 0.5)) * direction * 0.5 + 0.5;

    if (!SharpenEnabled)
    {
        output.sv_target1.xyw = float3(vtChannel1TextureSample.x * gbChannel0TextureSample.w
            + gbChannel0TextureSample.x, sum10.yx);
    }
    else
    {
        output.sv_target1.xyw = float3(value2.x * factor1.z + factor1.x, condition ? 0.5 : sum10.yx);
    }

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT input, uniform bool HeightMapEnabled)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = float4(tex2Dlod(g_vtChannel0Sampler, float4(input.texcoord1, 0.0, 0.0)).xyz, 0.5);
    output.sv_target1 = float4(1.0, 0.5, 0.0, 0.5);
    output.sv_target2 = float4(0.0, 0.09803922, 1.0, 0.0);
    output.sv_target3.z = 0.0;

    if (!HeightMapEnabled)
    {
        output.sv_target3.xyw = 0.0;
    }
    else
    {
        output.sv_target3.xyw = 0.5;
    }

    return output;
}

PS_OUTPUT_2 fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT_2 output;

    output.sv_depth0 = tex2Dlod(g_srcTextureLinearSampler, float4(input.texcoord1, 0.0, 0.0)).w < 1.0 ? 1.0 : 0.0;

    return output;
}

VS_OUTPUT_1 fxo_entry5(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float2 sum = input.position0.xy * float2(0.5, -0.5) + 0.5;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = lerp(lerp(g_tileCornersWS[0].xyz, g_tileCornersWS[1].xyz, sum.y),
        lerp(g_tileCornersWS[2].xyz, g_tileCornersWS[3].xyz, sum.y), sum.x);

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT_1 input)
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
    int value10 = value6 + 0;

    output.sv_target0 = mul(float4(float3(input.texcoord0.x,
        lerp(lerp(g_atlasTilesHM.Load(int3(value5, value6, 0)).x, g_atlasTilesHM.Load(int3(value7, value10, value9)).x,
        value3), blended, value4), input.texcoord0.z), 1.0), g_viewProjMat).z;

    return output;
}

VS_OUTPUT_1 fxo_entry7(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float2 sum = input.position0.xy * float2(0.5, -0.5) + 0.5;
    float2 blended = lerp(lerp(g_tileCornersWS[0].xz, g_tileCornersWS[1].xz, sum.y),
        lerp(g_tileCornersWS[2].xz, g_tileCornersWS[3].xz, sum.y), sum.x);
    float2 sum1 = min(max(blended, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value = min(max(floor(sum1 * g_atlasDescHM.grid.xy), 0.0), 1.0 / g_atlasDescHM.grid.zw - 1.0);
    float2 sum2 = sum1 * g_atlasDescHM.grid.xy - value;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value1 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value2 = floor(atlasIndirectHMSample.x - value1 / g_atlasDescHM.grid.z);
    float sum3 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum4 = value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum5 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum3;
    float sum6 = (value1 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum4;
    float sum7 = min(sum5, sum5 * sum2.x) + sum3;
    float sum8 = min(sum6, sum6 * sum2.y) + sum4;
    float value3 = frac(sum7);
    float value4 = frac(sum8);
    int value5 = int(sum7);
    int value6 = int(sum8);
    int value7 = value5 + 1;
    int value8 = value6 + 1;
    int value9 = 0 + 0;
    float blended1 = lerp(g_atlasTilesHM.Load(int3(value5 + 0, value8, value9)).x,
        g_atlasTilesHM.Load(int3(value7, value8, value9)).x, value3);

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = float3(blended.x,
        lerp(lerp(g_atlasTilesHM.Load(int3(value5, value6, 0)).x,
        g_atlasTilesHM.Load(int3(value7, value6 + 0, value9)).x, value3), blended1, value4), blended.y);

    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    output.sv_target0 = mul(float4(input.texcoord0, 1.0), g_viewProjMat).z;

    return output;
}

VS_OUTPUT_2 fxo_entry9(VS_INPUT_2 input)
{
    VS_OUTPUT_2 output;
    uint value = uint(input.position0.z) << 1u;

    output.sv_position0 = float4(input.position0.xy * g_quadConstants[value].xy + g_quadConstants[value].zw, 0.0, 1.0);
    output.texcoord0 = g_quadConstants[value + 1u];

    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;

    output.sv_target0 = input.texcoord0;

    return output;
}

technique BlendForward
{
    pass Pass_0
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
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_sharpenEnabled);
    }
}

technique BlendGBuffer_Terrain2_5
{
    pass Pass_0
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
            StencilFunc = (g_useStencil) ? EQUAL : DISABLE;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_heightMapEnabled, g_sharpenEnabled);
    }
    pass Pass_1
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
            StencilFunc = (g_useStencil) ? EQUAL : NEVER;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3(g_heightMapEnabled);
    }
}

technique CompressionDepthMask
{
    pass Pass_0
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
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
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

technique FillDepthPerPixel
{
    pass Pass_0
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
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry5();
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

technique FillDepthPerVertex
{
    pass Pass_0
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
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry8();
    }
}

technique FillIndirectionTexture
{
    pass Pass_0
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
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry9();
        PixelShader = compile ps_4_0 fxo_entry10();
    }
}

