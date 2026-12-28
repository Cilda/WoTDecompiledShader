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

struct TerrainDataPS
{
    float4 atlasParams;
    float4 atlasBorderSize;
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
    float4 tileOffset01;
    float4 tileOffset23;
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

struct TileAtlasLayout
{
    float4 borderSize;
    float4 tileScale;
    float4 tileOffset[8];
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

ubuffer VTConstants
{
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
};

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
bool g_hasHoles;
float3 g_cameraTarget;
float g_terrainScale;
TerrainDataVS g_terrainDataVS;
TerrainDataPS g_terrainDataPS;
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
TileAtlasLayout g_outlandTileLayout;
float g_blendMacroInfluence = 1.0;
float g_blendGlobalThreshold = 0.5;
float4 g_vtTileParams;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_isWireframe = false : [true, false];
selection int g_anisotropy = 8 : [1, 2, 4, 8];
selection int g_atlasAnisotropy = 8 : [1, 2, 4, 8];
selection int g_blockLayersCount = 1 : [1, 2];
selection bool g_bakeShadow = false : [true, false];
selection uint g_cascadesMipBias = 0 : [0, 1, 2];
selection int g_blendMode = 0 : [0, 1];
selection bool g_readDetail = true : [false, true];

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
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;
Texture2D g_normalMap;
Texture2D g_holesMap;
Texture2D g_blendMap0;
Texture2D g_blendMap1;
Texture2D g_blendMap2;
Texture2D g_blendMap3;
Texture2D g_globalAlbedoMap;
Texture2D g_globalOverlayMap;
Texture2D g_albedoHeightAtlas;
Texture2D g_normalGlossAtlas;
Texture2D g_albedoHeightMacroAtlas;
Texture2D g_normalGlossMacroAtlas;
Texture2D g_shadowMap;
Texture2D g_cascadeHM0;
Texture2D g_cascadeHM1;
Texture2D g_cascadeNM0;
Texture2D g_cascadeNM1;
Texture2D g_cascadeTM0;
Texture2D g_cascadeTM1;
Texture2D g_outlandTileAtlas;

sampler g_albedoHeightAtlasSamplerBilinearSampler = sampler_state
{
    Texture = g_albedoHeightAtlas;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_albedoHeightMacroAtlasSamplerBilinearSampler = sampler_state
{
    Texture = g_albedoHeightMacroAtlas;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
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

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input, uniform bool BakeShadow, uniform int BlendMode, uniform int BlockLayersCount,
    uniform bool ReadDetail)
{
    PS_OUTPUT_1 output;
    float2 product = tex2D(g_blendMapSampler0Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.yx;
    float2 product1 = tex2D(g_blendMapSampler1Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.wz;
    float dotProduct = dot(float4(product.yx, product1.yx), float4(1.0, 1.0, 1.0, 1.0));
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2.zw, 0.0, 0.0));
    float sum2 = dot(g_blockDataPS[0].layerUProjection[2].xyz, input.texcoord0) + 0.5;
    float sum3 = 0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, input.texcoord0) * 1.0;
    float sum4 = dot(g_blockDataPS[0].layerUProjection[3].xyz, input.texcoord0) + 0.5;
    float sum5 = 0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, input.texcoord0) * 1.0;
    float product4 = sum3 * 0.125;
    float product5 = sum5 * 0.125;
    float value2 = frac(sum2 * 0.125);
    float value3 = frac(sum4 * 0.125);
    float4 albedoHeightMacroAtlasSample4 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
        float4(float2((g_terrainDataPS.atlasBorderSize.z * value3 + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z,
        (g_terrainDataPS.atlasBorderSize.w * frac(product5) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w), 0.0, g_vtTileParams.y));
    float4 albedoHeightMacroAtlasSample5 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
        float4(float2((g_terrainDataPS.atlasBorderSize.z * value2 + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x,
        (g_terrainDataPS.atlasBorderSize.w * frac(product4) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y), 0.0, g_vtTileParams.y));
    float sum14 = dot(g_blockDataPS[0].layerUProjection[0].xyz, input.texcoord0) + 0.5;
    float sum15 = 0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, input.texcoord0) * 1.0;
    float sum16 = dot(g_blockDataPS[0].layerUProjection[1].xyz, input.texcoord0) + 0.5;
    float sum17 = 0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, input.texcoord0) * 1.0;
    float product16 = sum15 * 0.125;
    float product17 = sum17 * 0.125;
    float value23 = frac(sum14 * 0.125);
    float value24 = frac(sum16 * 0.125);
    float4 albedoHeightMacroAtlasSample6 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
        float4(float2((g_terrainDataPS.atlasBorderSize.z * value23 + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x,
        (g_terrainDataPS.atlasBorderSize.w * frac(product16) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y), 0.0, g_vtTileParams.y));
    float4 albedoHeightMacroAtlasSample7 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
        float4(float2((g_terrainDataPS.atlasBorderSize.z * value24 + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z,
        (g_terrainDataPS.atlasBorderSize.w * frac(product17) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w), 0.0, g_vtTileParams.y));
    float2 sum29 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;

    output.sv_target0.w = 1.0;

    if (BakeShadow)
    {
        output.sv_target1.z = tex2D(g_shadowMapSampler, input.texcoord2.xy).y;
    }
    else
    {
        output.sv_target1.z = 1.0;
    }

    output.sv_target1.xyw = float3(normalize(float3(sum29.y, sqrt(1.0 - min(dot(sum29.yx, sum29.yx), 1.0)),
        sum29.x)).xz * 0.5 + 0.5, 1.0);

    float blended, value15, value20, product31, blended1, value16, value17, value18, product14, product15, product32,
        product33, product30;
    float2 ratio3, ratio2;
    float4 albedoHeightAtlasSample2, albedoHeightAtlasSample3, albedoHeightMacroAtlasSample,
        albedoHeightMacroAtlasSample1, albedoHeightAtlasSample4, albedoHeightAtlasSample5,
        albedoHeightMacroAtlasSample2, albedoHeightMacroAtlasSample3;

    if (BlockLayersCount == 2)
    {
        float2 product2 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        float2 product3 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;

        dotProduct += dot(float4(product2.yx, product3.yx), float4(1.0, 1.0, 1.0, 1.0));
        ratio2 = product2 / dotProduct;
        ratio3 = product3 / dotProduct;

        float sum6 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0) + 0.5;
        float sum7 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0) * 1.0;
        float sum8 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0) + 0.5;
        float sum9 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0) * 1.0;
        float product8 = sum7 * 0.125;
        float product9 = sum9 * 0.125;
        float value9 = frac(sum6 * 0.125);
        float value10 = frac(sum8 * 0.125);

        albedoHeightMacroAtlasSample = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value9 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(product8) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y), 0.0, g_vtTileParams.y));
        albedoHeightMacroAtlasSample1 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value10 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(product9) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w), 0.0, g_vtTileParams.y));

        float sum10 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0) + 0.5;
        float sum11 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0) * 1.0;
        float sum12 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0) + 0.5;
        float sum13 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0) * 1.0;
        float product10 = sum11 * 0.125;
        float product11 = sum13 * 0.125;
        float value13 = frac(sum10 * 0.125);
        float value14 = frac(sum12 * 0.125);

        albedoHeightMacroAtlasSample2 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value13 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(product10) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y), 0.0, g_vtTileParams.y));
        albedoHeightMacroAtlasSample3 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value14 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(product11) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w), 0.0, g_vtTileParams.y));
        product30 = max(albedoHeightMacroAtlasSample.w, 0.003921569) * ratio2.y;
        product31 = max(albedoHeightMacroAtlasSample1.w, 0.003921569) * ratio2.x;
        product32 = max(albedoHeightMacroAtlasSample2.w, 0.003921569) * ratio3.y;
        product33 = max(albedoHeightMacroAtlasSample3.w, 0.003921569) * ratio3.x;

        if (ReadDetail)
        {
            float value7 = frac(sum6);
            float value8 = frac(sum8);

            albedoHeightAtlasSample2 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
                float4(float2((g_terrainDataPS.atlasBorderSize.z * value7 + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x,
                (g_terrainDataPS.atlasBorderSize.w * frac(sum7) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y), 0.0, g_vtTileParams.x));
            albedoHeightAtlasSample3 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
                float4(float2((g_terrainDataPS.atlasBorderSize.z * value8 + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z,
                (g_terrainDataPS.atlasBorderSize.w * frac(sum9) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w), 0.0, g_vtTileParams.x));

            float value11 = frac(sum10);
            float value12 = frac(sum12);

            albedoHeightAtlasSample4 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
                float4(float2((g_terrainDataPS.atlasBorderSize.z * value11 + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x,
                (g_terrainDataPS.atlasBorderSize.w * frac(sum11) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y), 0.0, g_vtTileParams.x));
            albedoHeightAtlasSample5 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
                float4(float2((g_terrainDataPS.atlasBorderSize.z * value12 + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z,
                (g_terrainDataPS.atlasBorderSize.w * frac(sum13) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w), 0.0, g_vtTileParams.x));
            value15 = max(albedoHeightAtlasSample2.w, 0.003921569);
            value16 = max(albedoHeightAtlasSample3.w, 0.003921569);
            value17 = max(albedoHeightAtlasSample4.w, 0.003921569);
            value18 = max(albedoHeightAtlasSample5.w, 0.003921569);
            product14 = value17 * ratio3.y;
            product15 = value18 * ratio3.x;
            value20 = max(value16 * ratio2.x, value15 * ratio2.y);

            if (BlendMode == 0)
            {
                blended = lerp(albedoHeightAtlasSample2.w, albedoHeightMacroAtlasSample.w, g_vtTileParams.w);
                blended1 = lerp(albedoHeightAtlasSample3.w, albedoHeightMacroAtlasSample1.w, g_vtTileParams.w);
            }
        }
    }

    float sum1, value25, blended6, product34, sum19, sum28, value27, value4, value6, blended7, blended8, blended9;
    float3 blended2, blended3, factor, blended4, blended5, factor1, sum20, sum21, sum22, factor2, sum23, sum24, sum25,
        factor3;
    float4 albedoHeightAtlasSample, albedoHeightAtlasSample1, albedoHeightAtlasSample6, albedoHeightAtlasSample7;

    if (BlendMode == 0 || ReadDetail)
    {
        sum1 = 1.0 - g_vtTileParams.z;

        if (ReadDetail)
        {
            float value = frac(sum2);
            float value1 = frac(sum4);

            albedoHeightAtlasSample = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
                float4(float2((g_terrainDataPS.atlasBorderSize.z * value + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x,
                (g_terrainDataPS.atlasBorderSize.w * frac(sum3) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y), 0.0, g_vtTileParams.x));
            albedoHeightAtlasSample1 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
                float4(float2((g_terrainDataPS.atlasBorderSize.z * value1 + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z,
                (g_terrainDataPS.atlasBorderSize.w * frac(sum5) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w), 0.0, g_vtTileParams.x));
            value4 = max(albedoHeightAtlasSample.w, 0.003921569);
            value6 = max(albedoHeightAtlasSample1.w, 0.003921569);

            float value21 = frac(sum14);
            float value22 = frac(sum16);

            albedoHeightAtlasSample6 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
                float4(float2((g_terrainDataPS.atlasBorderSize.z * value21 + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x,
                (g_terrainDataPS.atlasBorderSize.w * frac(sum15) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y), 0.0, g_vtTileParams.x));
            value25 = max(albedoHeightAtlasSample6.w, 0.003921569);
            albedoHeightAtlasSample7 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
                float4(float2((g_terrainDataPS.atlasBorderSize.z * value22 + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z,
                (g_terrainDataPS.atlasBorderSize.w * frac(sum17) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w), 0.0, g_vtTileParams.x));
            value27 = max(albedoHeightAtlasSample7.w, 0.003921569);

            float sum18 = 1.0 - g_vtTileParams.w;

            product34 = sum1 * sum18;

            if (BlendMode == 0)
            {
                blended6 = lerp(albedoHeightAtlasSample6.w, albedoHeightMacroAtlasSample6.w, g_vtTileParams.w);
                blended7 = lerp(albedoHeightAtlasSample7.w, albedoHeightMacroAtlasSample7.w, g_vtTileParams.w);
                blended8 = lerp(albedoHeightAtlasSample.w, albedoHeightMacroAtlasSample5.w, g_vtTileParams.w);
                blended9 = lerp(albedoHeightAtlasSample1.w, albedoHeightMacroAtlasSample4.w, g_vtTileParams.w);
                sum19 = 1.0 - sum18 * sum1;
                sum20 = g_blockDataPS[0].blendMacroInfluence[1].x
                    * (saturate(albedoHeightMacroAtlasSample7.xyz - g_blockDataPS[0].tileColor[1].xyz * product34)
                    - albedoHeightMacroAtlasSample7.xyz * sum19) + albedoHeightMacroAtlasSample7.xyz * sum19;
                sum21 = g_blockDataPS[0].blendMacroInfluence[0].x
                    * (saturate(albedoHeightMacroAtlasSample6.xyz - g_blockDataPS[0].tileColor[0].xyz * product34)
                    - albedoHeightMacroAtlasSample6.xyz * sum19) + sum19 * albedoHeightMacroAtlasSample6.xyz;
                sum22 = g_blockDataPS[0].blendMacroInfluence[2].x
                    * (saturate(albedoHeightMacroAtlasSample5.xyz - g_blockDataPS[0].tileColor[2].xyz * product34)
                    - albedoHeightMacroAtlasSample5.xyz * sum19) + sum19 * albedoHeightMacroAtlasSample5.xyz;
                factor2 = saturate(albedoHeightMacroAtlasSample4.xyz - g_blockDataPS[0].tileColor[3].xyz * product34);

                if (BlockLayersCount == 2)
                {
                    sum23 = g_blockDataPS[1].blendMacroInfluence[0].x
                        * (saturate(albedoHeightMacroAtlasSample.xyz - g_blockDataPS[1].tileColor[0].xyz * product34)
                        - albedoHeightMacroAtlasSample.xyz * sum19) + sum19 * albedoHeightMacroAtlasSample.xyz;
                    sum24 = g_blockDataPS[1].blendMacroInfluence[1].x
                        * (saturate(albedoHeightMacroAtlasSample1.xyz - g_blockDataPS[1].tileColor[1].xyz * product34)
                        - albedoHeightMacroAtlasSample1.xyz * sum19) + sum19 * albedoHeightMacroAtlasSample1.xyz;
                    sum25 = g_blockDataPS[1].blendMacroInfluence[2].x
                        * (saturate(albedoHeightMacroAtlasSample2.xyz - g_blockDataPS[1].tileColor[2].xyz * product34)
                        - albedoHeightMacroAtlasSample2.xyz * sum19) + sum19 * albedoHeightMacroAtlasSample2.xyz;
                    factor3 = saturate(albedoHeightMacroAtlasSample3.xyz - g_blockDataPS[1].tileColor[3].xyz
                        * product34);
                }
            }
        }

        if (BlendMode == 0)
        {
            sum28 = g_vtTileParams.w + g_vtTileParams.z;

            if (!ReadDetail)
            {
                if (BlockLayersCount == 2)
                {
                    blended2 = lerp(albedoHeightMacroAtlasSample3.xyz, saturate(albedoHeightMacroAtlasSample3.xyz),
                        g_blockDataPS[1].blendMacroInfluence[3].x);
                    blended3 = lerp(albedoHeightMacroAtlasSample2.xyz, saturate(albedoHeightMacroAtlasSample2.xyz),
                        g_blockDataPS[1].blendMacroInfluence[2].x);
                    factor = saturate(albedoHeightMacroAtlasSample1.xyz);
                }

                blended4 = lerp(albedoHeightMacroAtlasSample4.xyz, saturate(albedoHeightMacroAtlasSample4.xyz),
                    g_blockDataPS[0].blendMacroInfluence[3].x);
                blended5 = lerp(albedoHeightMacroAtlasSample5.xyz, saturate(albedoHeightMacroAtlasSample5.xyz),
                    g_blockDataPS[0].blendMacroInfluence[2].x);
                factor1 = saturate(albedoHeightMacroAtlasSample6.xyz);
            }
        }
    }

    float2 ratio = product / dotProduct;
    float2 ratio1 = product1 / dotProduct;
    float product26 = ratio.y * max(albedoHeightMacroAtlasSample6.w, 0.003921569);
    float product27 = ratio.x * max(albedoHeightMacroAtlasSample7.w, 0.003921569);
    float product28 = ratio1.y * max(albedoHeightMacroAtlasSample5.w, 0.003921569);
    float product29 = ratio1.x * max(albedoHeightMacroAtlasSample4.w, 0.003921569);
    float dotProduct1 = dot(float4(product26, product27, product28, product29), float4(1.0, 1.0, 1.0, 1.0));
    float3 sum30;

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

        sum30 = globalAlbedoMapSample.xyz - sum * sum1;
    }

    float product24, product35, dotProduct3, product23, product38, product25, product22, product36, product37;

    if (ReadDetail)
    {
        float product6 = value4 * ratio1.y;
        float product7 = value4 * ratio1.y;
        float value5;

        if (BlockLayersCount == 1)
        {
            value5 = product7;
        }
        else
        {
            value5 = product6;
        }

        float product12 = value6 * ratio1.x;
        float product13 = value6 * ratio1.x;
        float value19;

        if (BlockLayersCount == 1)
        {
            value19 = product13;
        }
        else
        {
            value19 = product12;
        }

        float product18 = value25 * ratio.y;
        float product19 = value25 * ratio.y;
        float value26;

        if (BlockLayersCount == 1)
        {
            value26 = product19;
        }
        else
        {
            value26 = product18;
        }

        float product20 = value27 * ratio.x;
        float product21 = value27 * ratio.x;
        float value29, value28;

        if (BlockLayersCount == 1)
        {
            value28 = product21;
        }
        else
        {
            value28 = product20;
            value29 = max(max(max(max(product13, product7), max(product21, product19)), 0.0),
                max(max(product15, product14), value20));
            product22 = max(value15 * ratio2.y - value29 + 0.05, 0.0) * ratio2.y;
            product23 = max(value16 * ratio2.x - value29 + 0.05, 0.0) * ratio2.x;
            product24 = max(value17 * ratio3.y - value29 + 0.05, 0.0) * ratio3.y;
            product25 = max(value18 * ratio3.x - value29 + 0.05, 0.0) * ratio3.x;
        }

        if (BlockLayersCount == 1)
        {
            value29 = max(max(max(product12, product6), max(product20, product18)), 0.0);
        }

        product35 = max(value26 + 0.05 - value29, 0.0) * ratio.y;
        product36 = max(value28 + 0.05 - value29, 0.0) * ratio.x;
        product37 = max(value5 + 0.05 - value29, 0.0) * ratio1.y;
        product38 = max(value19 + 0.05 - value29, 0.0) * ratio1.x;
        dotProduct3 = dot(float4(product35, product36, product37, product38), float4(1.0, 1.0, 1.0, 1.0));

        if (BlockLayersCount == 2)
        {
            dotProduct3 += dot(float4(product22, product23, product24, product25), float4(1.0, 1.0, 1.0, 1.0));
        }
    }

    float ratio9, ratio10, ratio11, ratio8;
    uint value31;

    if (BlockLayersCount == 2)
    {
        dotProduct1 += dot(float4(product30, product31, product32, product33), float4(1.0, 1.0, 1.0, 1.0));
        ratio8 = product30 / dotProduct1;
        ratio9 = product31 / dotProduct1;
        ratio10 = product32 / dotProduct1;
        ratio11 = product33 / dotProduct1;

        if (BlendMode == 0 && !ReadDetail)
        {
            bool condition = ratio9 < ratio8;
            bool condition1 = ratio10 < ratio9;
            bool condition2 = ratio10 < ratio8;
            uint value30 = ratio11 < ratio10 ? 2u : 3u;

            value31 = condition ? (condition2 ? (ratio11 < ratio8 ? 0u : 3u) : value30) : condition1
                ? (ratio11 < ratio9 ? 1u : 3u) : value30;
        }
    }

    float ratio4 = product26 / dotProduct1;
    float ratio5 = product27 / dotProduct1;
    float ratio6 = product28 / dotProduct1;
    float ratio7 = product29 / dotProduct1;
    bool condition5, condition6, condition8, condition10;
    float blended11, blended17, product39, blended12, blended13, blended10, blended16, blended14, blended15;
    float3 sum27, sum31, sum32, sum26;
    uint value35, value43, value39;

    if (!ReadDetail)
    {
        if (BlendMode == 1)
        {
            sum26 = albedoHeightMacroAtlasSample4.xyz * ratio7
                + (albedoHeightMacroAtlasSample5.xyz * ratio6
                + (albedoHeightMacroAtlasSample6.xyz * ratio4 + ratio5 * albedoHeightMacroAtlasSample7.xyz));
        }
        else
        {
            sum27 = blended4 * ratio7
                + (blended5 * ratio6 + (lerp(albedoHeightMacroAtlasSample6.xyz, factor1,
                g_blockDataPS[0].blendMacroInfluence[0].x) * ratio4 + ratio5
                * lerp(albedoHeightMacroAtlasSample7.xyz, saturate(albedoHeightMacroAtlasSample7.xyz),
                g_blockDataPS[0].blendMacroInfluence[1].x)));

            bool condition3 = ratio6 < ratio5;
            uint value32 = ratio7 < ratio5 ? 1u : 3u;
            uint value33 = ratio7 < ratio6 ? 2u : 3u;
            uint value34 = ratio5 < ratio4 ? (ratio6 < ratio4 ? (ratio7 < ratio4 ? 0u : 3u) : value33) : condition3
                ? value32 : value33;
            float dotProduct2 = dot(float4(ratio4, ratio5, ratio6, ratio7), fxo_table2_0[value34]);
            bool condition4 = 0.0 < dotProduct2;

            value35 = condition4 ? value34 : 0u;

            if (BlockLayersCount == 2)
            {
                condition5 = (condition4 ? dotProduct2 : 0.0) < dot(float4(ratio8, ratio9, ratio10, ratio11),
                    fxo_table2_0[value31]);
                condition6 = (condition5 ? 1 : false && condition4 ? -1 : 0) == 0;
            }
        }
    }
    else
    {
        blended14 = lerp(product35 / dotProduct3, ratio4, g_vtTileParams.w);
        blended15 = lerp(product36 / dotProduct3, ratio5, g_vtTileParams.w);
        blended16 = lerp(product37 / dotProduct3, ratio6, g_vtTileParams.w);
        blended17 = lerp(product38 / dotProduct3, ratio7, g_vtTileParams.w);

        bool condition7 = blended16 < blended15;
        uint value36 = blended17 < blended15 ? 1u : 3u;
        uint value37 = blended17 < blended16 ? 2u : 3u;
        uint value38 = blended15 < blended14 ? (blended16 < blended14 ? (blended17 < blended14 ? 0u : 3u) : value37)
            : condition7 ? value36 : value37;
        float dotProduct4 = dot(float4(blended14, blended15, blended16, blended17), fxo_table2_0[value38]);

        condition8 = 0.0 < dotProduct4;
        value39 = condition8 ? value38 : 0u;
        sum31 = albedoHeightAtlasSample1.xyz * blended17
            + (albedoHeightAtlasSample.xyz * blended16
            + (albedoHeightAtlasSample6.xyz * blended14 + albedoHeightAtlasSample7.xyz * blended15));

        bool condition11;
        float albedoHeightAtlasW;

        if (BlockLayersCount == 2)
        {
            blended10 = lerp(product22 / dotProduct3, ratio8, g_vtTileParams.w);
            blended11 = lerp(product23 / dotProduct3, ratio9, g_vtTileParams.w);
            blended12 = lerp(product24 / dotProduct3, ratio10, g_vtTileParams.w);
            blended13 = lerp(product25 / dotProduct3, ratio11, g_vtTileParams.w);

            bool condition9 = blended12 < blended11;
            uint value40 = blended13 < blended11 ? 1u : 3u;
            uint value41 = blended13 < blended12 ? 2u : 3u;
            uint value42 = blended11 < blended10
                ? (blended12 < blended10 ? (blended13 < blended10 ? 0u : 3u) : value41) : condition9 ? value40
                : value41;

            condition10 = (condition8 ? dotProduct4 : 0.0) < dot(float4(blended10, blended11, blended12, blended13),
                fxo_table2_0[value42]);
            value43 = condition10 ? value42 : value39;
            sum31 = albedoHeightAtlasSample5.xyz * blended13
                + (albedoHeightAtlasSample4.xyz * blended12
                + (albedoHeightAtlasSample3.xyz * blended11 + (albedoHeightAtlasSample2.xyz * blended10 + sum31)));

            if (BlendMode == 1)
            {
                value39 = value43 + (condition10 ? 4u : 0u);
                condition11 = value39 == 6u;
            }
        }
        else if (BlendMode == 1)
        {
            albedoHeightAtlasW = albedoHeightAtlasSample1.w;
        }

        if (BlendMode == 1)
        {
            if (BlockLayersCount == 2)
            {
                albedoHeightAtlasW = value39 == 3u ? albedoHeightAtlasSample1.w : value39 == 4u
                    ? albedoHeightAtlasSample2.w : value39 == 5u ? albedoHeightAtlasSample3.w : condition11
                    ? albedoHeightAtlasSample4.w : albedoHeightAtlasSample5.w;
            }

            float value44 = value39 == 2u ? albedoHeightAtlasSample.w : albedoHeightAtlasW;

            product39 = saturate((value39 == 0u ? albedoHeightAtlasSample6.w : value39 == 1u
                ? albedoHeightAtlasSample7.w : value44) * 3.0) * product34;
            sum32 = albedoHeightMacroAtlasSample4.xyz * blended17
                + (albedoHeightMacroAtlasSample5.xyz * blended16
                + (albedoHeightMacroAtlasSample6.xyz * blended14 + albedoHeightMacroAtlasSample7.xyz * blended15));

            if (BlockLayersCount == 1)
            {
                sum26 = lerp(sum32, sum31, product39);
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
                sum26 = albedoHeightMacroAtlasSample3.xyz * ratio11
                    + (albedoHeightMacroAtlasSample2.xyz * ratio10
                    + (albedoHeightMacroAtlasSample1.xyz * ratio9
                    + (albedoHeightMacroAtlasSample.xyz * ratio8 + sum26)));
            }
            else
            {
                sum26 = lerp(albedoHeightMacroAtlasSample3.xyz * blended13
                    + (albedoHeightMacroAtlasSample2.xyz * blended12
                    + (albedoHeightMacroAtlasSample1.xyz * blended11
                    + (albedoHeightMacroAtlasSample.xyz * blended10 + sum32))), sum31, product39);
            }
        }
    }
    else
    {
        bool condition12;

        if (ReadDetail)
        {
            sum27 = (g_blockDataPS[0].blendMacroInfluence[3].x * (factor2 - albedoHeightMacroAtlasSample4.xyz * sum19)
                + sum19 * albedoHeightMacroAtlasSample4.xyz) * blended17
                + (sum22 * blended16 + (sum21 * blended14 + blended15 * sum20));

            if (BlockLayersCount == 2)
            {
                condition12 = (condition10 ? 1 : false && condition8 ? -1 : 0) == 0;
            }
        }
        else if (BlockLayersCount == 2)
        {
            sum27 = blended2 * ratio11
                + (blended3 * ratio10 + (lerp(albedoHeightMacroAtlasSample1.xyz, factor,
                g_blockDataPS[1].blendMacroInfluence[1].x) * ratio9
                + (lerp(albedoHeightMacroAtlasSample.xyz, saturate(albedoHeightMacroAtlasSample.xyz),
                g_blockDataPS[1].blendMacroInfluence[0].x) * ratio8 + sum27)));
        }

        float value45;

        if (BlockLayersCount == 2 && ReadDetail)
        {
            sum27 = (g_blockDataPS[1].blendMacroInfluence[3].x * (factor3 - albedoHeightMacroAtlasSample3.xyz * sum19)
                + sum19 * albedoHeightMacroAtlasSample3.xyz) * blended13
                + (sum25 * blended12 + (sum24 * blended11 + (sum23 * blended10 + sum27)));
        }
        else if (BlockLayersCount == 1)
        {
            if (!ReadDetail)
            {
                value45 = dot(float4(albedoHeightMacroAtlasSample6.w, albedoHeightMacroAtlasSample7.w,
                    albedoHeightMacroAtlasSample5.w, albedoHeightMacroAtlasSample4.w), fxo_table2_0[value35]);
            }
            else
            {
                value45 = dot(float4(blended6, blended7, blended8, blended9), fxo_table2_0[value39]);
            }
        }
        else
        {
            value45 = dot(float4(condition6 ? albedoHeightMacroAtlasSample6.w : albedoHeightMacroAtlasSample.w,
                condition6 ? albedoHeightMacroAtlasSample7.w : albedoHeightMacroAtlasSample1.w, condition6
                ? albedoHeightMacroAtlasSample5.w : albedoHeightMacroAtlasSample2.w, condition6
                ? albedoHeightMacroAtlasSample4.w : albedoHeightMacroAtlasSample3.w),
                fxo_table2_0[condition5 ? value31 : value35]);
        }

        if (BlockLayersCount == 2 && ReadDetail)
        {
            value45 = dot(float4(condition12 ? blended6 : blended, condition12 ? blended7 : blended1, condition12
                ? blended8 : lerp(albedoHeightAtlasSample4.w, albedoHeightMacroAtlasSample2.w, g_vtTileParams.w),
                condition12 ? blended9 : lerp(albedoHeightAtlasSample5.w, albedoHeightMacroAtlasSample3.w,
                g_vtTileParams.w)), fxo_table2_0[value43]);
        }

        sum33 = sum30 * saturate(saturate((g_blendGlobalThreshold - value45) / g_blendGlobalThreshold) + sum28) + sum1
            * sum27;

        if (!ReadDetail)
        {
            output.sv_target0.xyz = sum33;
        }
    }

    if (BlendMode == 1)
    {
        output.sv_target0.xyz = lerp(sum26, globalAlbedoMapSample.xyz, g_vtTileParams.z);
    }
    else if (ReadDetail)
    {
        output.sv_target0.xyz = sum31 * product34 + sum33;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry2(g_bakeShadow, g_blendMode, g_blockLayersCount, g_readDetail);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry2(g_bakeShadow, g_blendMode, g_blockLayersCount, g_readDetail);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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

