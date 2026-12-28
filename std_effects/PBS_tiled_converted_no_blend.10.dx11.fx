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
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_layoutExtra < bool exposed = true; string xControl = "CheckBox"; string xGroupName = "Global Maps"; string xName = "Global Normal Apply"; string desc = "Enables normal blending with Global Normal texture"; >;
float4 g_dirtColorParams < bool exposed = true; string xGroupName = "Dirt Settings"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 1, 0.01, 2}; string xName = "Gloss"; string yGroupName = "Tile 1"; string yName = "Weight - ColorTex Albedo"; > = float4(0.9, 0.0, 0.0, 0.0);
float4 g_glossColorParams < bool exposed = true; string xyzControl = "Slider"; float4 xyzRange = {0, 1, 0.01, 2}; string xGroupName = "Tile 1"; string xName = "Weight - ColorTex Gloss"; >;
float4 g_rtaRecolorParams < bool exposed = true; string xyzControl = "Slider"; float4 xyzRange = {0, 1, 0.01, 2}; string xGroupName = "Tile 1"; string xName = "Weight - RTA Recolor Cancel"; >;
float4 g_dirtTint < bool exposed = true; string groupName = "Dirt Settings"; string name = "Dirt Tint Color"; string desc = "RGB - tint color, A - transparency"; string control = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 0.5);
float4 g_tile0TintBase < bool exposed = true; string groupName = "Tile 1"; string name = "Tile Tint Color"; string desc = "RGB - albedo, A - gloss"; string control = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 0.5);
float4 g_dirtColor < bool exposed = true; string groupName = "Dirt Settings"; string xyzwControl = "Slider"; string xName = "Dirt Colorization"; float4 xRange = {0, 1, 0.05, 2}; string yName = "Metalness"; float4 yRange = {0, 1, 0.01, 2}; string wName = "Gradient"; float4 wRange = {0, 1, 0.05, 2}; > = float4(0.47, 0.0, 0.0, 1.0);
float4 g_saturationParams < bool exposed = true; string control = "Slider"; string desc = "Saturation adjustment. Desaturation [-1..0) Saturation (0..2]"; float4 range = {-1, 2, 0.01, 2}; string xGroupName = "Tile 1"; string xName = "Tile Saturation"; string wGroupName = "Global Maps"; string wName = "Color Texture Saturation"; >;
float4 g_tileUVScale < bool exposed = true; string control = "DragControl"; float4 range = {0, 20, 0.01, 2}; string zwGroupName = "Global Maps"; string zwName = "Global Normal UV Scale"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_offsetTile01 < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string xyGroupName = "Tile 1"; string xyControl = "DragControl"; string xyName = "Tile UV Offset"; >;
float4 g_offsetTile2Dirt < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string zwGroupName = "Dirt Settings"; string zwControl = "DragControl"; string zwName = "Dirt UV Offset"; >;
float4 g_scaleDirt < bool exposed = true; string control = "DragControl"; string xyGroupName = "Dirt Settings"; float4 xyRange = {0, 20, 0.01, 2}; string xyName = "Dirt Scale"; string zwGroupName = "Tile 1"; string zwName = "Tile UV Scale"; float4 zwRange = {0, 100, 0.01, 2}; > = float4(0.73, 0.73, 1.0, 1.0);
float4 g_tilesUVScale1 < bool exposed = true; float4 range = {0, 100, 0.01, 2}; string control = "DragControl"; > = float4(1.0, 1.0, 1.0, 1.0);
int g_uvSet < bool exposed = true; string groupName = "Global Maps"; string name = "Blend Map UV Channel"; string desc = "Select UV channel for Blend Mask"; string control = "ComboBox"; string values = "('UV0', 0);('UV1', 1);"; > = 1;
float4 g_tileMacroParams < bool exposed = true; string control = "DragControl"; string groupName = "Macro"; float4 xyRange = {0, 20, 0.01, 3}; float4 zwRange = {0, 10, 0.01, 2}; string xyName = "Macro UV Scale"; string zwName = "Macro UV Offset"; > = float4(0.43, 0.43, 0.0, 0.0);
float4 g_macroFade < bool exposed = true; string control = "DragControl"; string groupName = "Macro"; string xyName = "Fade-in (Near plane)"; float4 xyRange = {-100, 100, 0.1, 2}; string zwName = "Fade-out (Far plane)"; float4 zRange = {101, 10000, 0.1, 2}; float4 wRange = {0.01, 10000, 0.1, 2}; > = float4(0.01, 1.0, 10000.0, 100.0);
float4 g_macroParams < bool exposed = true; string control = "DragControl"; string groupName = "Macro"; string yName = "Weight - Albedo"; float4 yRange = {0, 1, 0.01, 2}; string zName = "Weight - Gloss"; float4 zRange = {-1, 1, 0.01, 2}; string wControl = "Slider"; string wName = "Macro UV Rotation"; float4 wRange = {-180, 180, 2, 2}; > = float4(0.0, 1.0, 1.0, 0.0);
float4 g_macroParamsWorldScale < bool exposed = true; string xyzControl = "DragControl"; string xyzGroupName = "Macro"; string xyzName = "Macro XYZ World Scale"; float4 xyzRange = {0, 20, 0.01, 3}; > = float4(1.0, 1.0, 1.0, 0.0);
float4 g_macroTint < bool exposed = true; string groupName = "Macro"; string name = "Macro Tint Color"; string desc = "RGB - albedo, A - gloss"; string control = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 0.5);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
float g_edgeDrawerData < bool exposedRuntime = true; >;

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
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Dithering"; > = false : [true, false];
selection int g_colorTexMode < bool exposed = true; string groupName = "Global Maps"; string name = "Color Texture Mode"; string control = "ComboBox"; string values = "('Tint', 0);('Replace', 1);"; string desc = "Tint - tint tiles to target value. Replace - replaces tile color with Color Texture RGB."; > = 0 : [0, 1];
selection int g_macroMode < bool exposed = true; string groupName = "Macro"; string name = "Macro Mode"; string control = "ComboBox"; string values = "('Off', 0);('Default', 1);('World Space Pivot', 2);('Triplanar Simplified', 3);"; string desc = "Off - macro disabled. Default - tile UV. World Space Pivot - tiling UV is offset by world-space position. Triplanar Simplified - UV is projected from world XYZ axes based on world normal."; > = 0 : [0, 1, 2, 3];
selection bool g_useRTA < bool exposed = true; string name = "RTA Apply"; string desc = "Enable to sample RTA (Repaint Transmission Alpha) textures for all tiles"; > = false : [false, true];
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];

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
Texture2D albedoHeightTile0 < bool exposed = true; string groupName = "Tile 1"; string name = "Albedo 1"; string desc = "BC3. RGB - albedo, A - height (default: gray 128)"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
Texture2D normalGlossSpecTile0 < bool exposed = true; string groupName = "Tile 1.Normal and Metallic"; string name = "Normal Gloss Spec 1"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile0}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
Texture2D metallicAOTile0 < bool exposed = true; string groupName = "Tile 1.Normal and Metallic"; string name = "Metallic AO 1"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile0}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
Texture2D rtaTile0 < bool exposed = true; string groupName = "Tile 1.Normal and Metallic"; string name = "Repaint Transmission Alpha 1"; string desc = "R-repaint mask, G-transmission, B-empty, A-alpha"; string autoValue = "{albedoHeightTile0}_rta"; string fileFilter = "*_rta.png;*_rta.tga;*_rta.dds"; >;
Texture2D blendMask < bool exposed = true; string groupName = "Global Maps"; string name = "Blend Mask"; string desc = "BC3. RG - packed tile weight, B - dirt, A - AO"; string fileFilter = "*_blend.png;*_bm.png"; >;
Texture2D colorTex < bool exposed = true; string groupName = "Global Maps"; string name = "Color Texture"; string desc = "BC3. RGB - albedo, A - gloss"; >;
Texture2D dirtMap < bool exposed = true; string groupName = "Dirt Settings"; string name = "Dirt Map"; string desc = "BC3. RGB - albedo, A - alpha"; >;
Texture2D globalNormalTex < bool exposed = true; string groupName = "Global Maps"; string name = "Global Normal Texture"; string desc = "BC5. RG - xy normal, 8 bit"; >;
Texture2D macroTex < bool exposed = true; string groupName = "Macro"; string name = "Macro Texture"; string desc = "BC3. RGB - albedo, A - gloss"; >;

SamplerState SS_FILTER_LINEAR_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float3 texcoord8 : TEXCOORD8;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
    float4 sv_target4 : SV_Target4;
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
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
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

struct PS_INPUT
{
    float4 sv_position0 : SV_Position0;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    uint2 value = input.normal0 >> uint2(8u, 16u) & 255u;
    uint2 value1 = input.tangent0 >> uint2(8u, 16u) & 255u;
    uint2 value2 = input.binormal0 >> uint2(8u, 16u) & 255u;
    float3 value3;

    if (g_writeGBufferVelocityBranch)
    {
        value3 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value3 = 0.0;
    }

    output.sv_position0 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord2 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, float2(value)
        * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, float2(value1)
        * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord4 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, float2(value2)
        * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord5 = transformed;
    output.texcoord6 = float4(value3, 0.0);
    output.texcoord8 = g_world[3].xyz;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform int ColorTexMode, uniform int MacroMode, uniform bool UseRTA,
    uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float3 product2 = (input8 ? 1.0 : -1.0) * input.texcoord2;
    float4 value19 = g_uvSet == 1 ? input.texcoord0 : input.texcoord0.zwxy;
    float sum = 1.0 - g_tile0TintBase.w;
    float sum1 = sum * 2.0;
    float sum2 = 1.0 - g_dirtColorParams.x;
    float2 sum5 = value19.xy * g_scaleDirt.zw + g_offsetTile01.xy;
    float4 gradientX = ddx(value19);
    float4 gradientY = ddy(value19);
    float4 product3 = gradientX.xyxy * g_scaleDirt;
    float4 product4 = gradientY.xyxy * g_scaleDirt;
    float4 albedoHeightTile0Sample = albedoHeightTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, sum5,
        product3.zw, product4.zw);
    float4 normalGlossSpecTile0Sample = normalGlossSpecTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, sum5,
        product3.zw, product4.zw);
    float4 metallicAOTile0Sample = metallicAOTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, sum5,
        product3.zw, product4.zw);
    float4 blendMaskSample = blendMask.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, value19.zw, 0.0);
    float2 sum6 = g_saturationParams.xw + 1.0;
    float3 sum7 = g_tile0TintBase.xyz * 2.0 + (UseRTA ? -1.0 : 0.0);
    float sum8 = (UseRTA ? 1.0 : 2.0) - 1.0;
    float sum9 = 1.0 - normalGlossSpecTile0Sample.x;
    float2 sum10 = normalGlossSpecTile0Sample.yw * 2.0 - 1.0;
    float product5 = sum1 * sum9;
    float4 colorTexSample = colorTex.SampleGrad(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, value19.zw, gradientX.zw,
        gradientY.zw);
    float3 factor2 = saturate(lerp(dot(colorTexSample.xyz, float3(0.2125, 0.7154, 0.0721)), colorTexSample.xyz,
        sum6.y));
    float2 value20;

    if (0.5 < g_layoutExtra.x)
    {
        value20 = globalNormalTex.SampleGrad(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, value19.zw * g_tileUVScale.zw,
            gradientX.zw * g_tileUVScale.zw, gradientY.zw * g_tileUVScale.zw).xy * 2.0 + sum10.yx - 1.0;
    }
    else
    {
        value20 = sum10.yx;
    }

    float sum11 = 1.0 - min(dot(value20, value20), 1.0);
    float3 sum12 = factor2 * 2.0 - 1.0;
    float4 factor4 = saturate(g_dirtTint * 2.0
        * dirtMap.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, value19.xy * g_scaleDirt.xy
        + g_offsetTile2Dirt.zw, product3.xy, product4.xy));
    float sum15 = blendMaskSample.z * 2.0 - 1.0;
    float factor5 = saturate(sum15 * 10.0);
    float product15 = sum15 * sum15;
    float blended1 = lerp(saturate(sum2 * 2.0 - 1.0), saturate(sum2 * 2.0), product5);
    float sum16 = saturate(g_dirtColor.y * 2.0) * (metallicAOTile0Sample.x - 0.2589) + 0.2589;
    float value24 = max(metallicAOTile0Sample.x, 0.784);
    float sum17 = g_dirtColor.y * 2.0 - 1.0;
    float2 value30 = dynamicObject ? float2(13.0, 141.0) : float2(12.0, 140.0);
    float value31 = applyOverlay ? value30.y : value30.x;
    float value32 = g_enableTerrainBlending ? value31 + 64.0 : value31;

    output.sv_target1 = float4(normalize(sqrt(sum11) * product2
        + (value20.x * input.texcoord3 + value20.y * input.texcoord4)) * 0.5 + 0.5, 1.0 - blendMaskSample.w
        * metallicAOTile0Sample.y);
    output.sv_target2.w = 0.0;

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord6.xy / input.texcoord6.z;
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

    float product1;

    if (AlphaTestEnable)
    {
        product1 = -float(alphaReference) * 0.003921569;

        if (product1 + 1.0 < 0.0)
        {
            discard;
        }
    }

    float sum4, value28, value29, product24, factor8;
    float2 product17, product18, product19;

    if (MacroMode != 0)
    {
        float sum3 = 1.0 - g_macroTint.w;

        sum4 = sum3 * 2.0;

        float product21 = g_macroParams.w * 0.017453292;

        value28 = sin(product21);
        value29 = cos(product21);

        float2 factor7 = saturate((length(input.texcoord5 - g_cameraPos.xyz) - g_macroFade.xz)
            / max(g_macroFade.yw, 0.0001));

        product24 = (1.0 - factor7.y) * factor7.x;
        factor8 = saturate(1.0 - float((0.0 < g_macroParams.z ? 1 : 0) + (g_macroParams.z < 0.0 ? -1 : 0)));

        if (MacroMode == 3)
        {
            float3 direction = normalize(abs(product2));
            float3 value25 = 1e-07 >= max(max(direction.z, direction.y), direction.x) - abs(product2)
                * rsqrt(dot(abs(product2), abs(product2))) ? 1.0 : 0.0;

            product17 = value25.y * input.texcoord5.xz;
            product18 = input.texcoord5.yz * value25.x;
            product19 = value25.z * input.texcoord5.xy;
        }
    }

    float product8;
    float4 rtaTile0Sample;

    if (UseRTA)
    {
        rtaTile0Sample = rtaTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, sum5, product3.zw, product4.zw);
        product8 = (1.0 - rtaTile0Sample.x) * g_rtaRecolorParams.x;

        if (AlphaTestEnable)
        {
            if (product1 + rtaTile0Sample.w < 0.0)
            {
                discard;
            }
        }

        sum7 = rtaTile0Sample.x * sum7 + 1.0;
        sum8 = rtaTile0Sample.x * sum8 + 1.0;
    }

    float3 factor = saturate(saturate(lerp(dot(albedoHeightTile0Sample.xyz, float3(0.2125, 0.7154, 0.0721)),
        albedoHeightTile0Sample.xyz, sum6.x)) * sum7);
    float factor1 = saturate(albedoHeightTile0Sample.w * sum8);
    float product16 = factor4.w
        * saturate((sum15 * sum15 - lerp(1.0 - factor1, factor1, factor5)) * (g_dirtColor.w * 6.0) + product15);
    float factor6 = saturate(1.0 - (product16 * (blended1 - sum9 * sum1) + product5)
        * (g_glossColorParams.x * ((1.0 - colorTexSample.w) * 2.0 - 1.0) + 1.0));

    if (!UseRTA)
    {
        output.sv_target0.z = 0.0;
    }
    else
    {
        output.sv_target0.z = rtaTile0Sample.y;
    }

    output.sv_target0.xw = float2(lerp(metallicAOTile0Sample.x, lerp(sum16, value24, saturate(sum17)), product16),
        (0.0 < input.texcoord6.w ? value32 + 32.0 : value32) * 0.003921569);

    float dotProduct, value21;

    if (ColorTexMode == 1)
    {
        dotProduct = dot(factor2, float3(0.2125, 0.7154, 0.0721));
    }
    else
    {
        value21 = sum12.x;
    }

    if (ColorTexMode == 1)
    {
        value21 = dotProduct * 2.0 - 1.0;
    }

    float sum13 = g_dirtColorParams.y * value21 + 1.0;
    float2 value22;

    if (ColorTexMode == 0)
    {
        value22 = g_dirtColorParams.y * sum12.yz + 1.0;
    }
    else
    {
        value22 = sum13;
    }

    float product6;

    if (UseRTA && (!DitherTestEnable || ColorTexMode == 1 || MacroMode == 0))
    {
        product6 = factor.x * sum13;
    }

    float2 product7;

    if (ColorTexMode == 0 || DitherTestEnable && MacroMode != 0 || UseRTA)
    {
        product7 = factor.yz * value22;
    }

    float value23, product9;
    float2 product10;

    if (!UseRTA || DitherTestEnable && MacroMode != 0 || ColorTexMode == 1)
    {
        product9 = factor.x * sum13;

        if (ColorTexMode == 1 && (!DitherTestEnable || MacroMode == 0 || UseRTA))
        {
            product10 = factor.yz * sum13;
        }

        if (ColorTexMode == 0 && UseRTA || ColorTexMode == 1 && (!DitherTestEnable || MacroMode == 0 || !UseRTA))
        {
            value23 = product9;
        }
    }

    if (UseRTA && (ColorTexMode == 0 && (!DitherTestEnable || MacroMode == 0) || ColorTexMode == 1 && DitherTestEnable
        && MacroMode != 0))
    {
        value23 = product6;
    }

    float2 factor3, product14;

    if (ColorTexMode == 1 || UseRTA)
    {
        float product11 = -factor.x * sum13;
        float2 product12 = -factor.yz * value22;
        float product13;

        if (ColorTexMode == 1)
        {
            if (DitherTestEnable && MacroMode != 0 && !UseRTA)
            {
                product10 = product7;
            }

            float3 sum14 = factor2 - dotProduct + dot(float3(value23, product10), float3(0.2125, 0.7154, 0.0721));

            product13 = g_dirtColorParams.y * (product11 + sum14.x);
            product14 = g_dirtColorParams.y * (product12 + sum14.yz);

            if (!DitherTestEnable || MacroMode == 0 || !UseRTA)
            {
                product9 = saturate(product13 + product9);
            }

            if (!DitherTestEnable || MacroMode == 0 || UseRTA)
            {
                factor3 = saturate(product14 + product10);
            }
        }
        else
        {
            product9 = product8 * (product11 + factor.x) + value23;
        }

        if (UseRTA)
        {
            if (ColorTexMode == 1)
            {
                if (!DitherTestEnable || MacroMode == 0)
                {
                    product9 = lerp(product9, product6, product8);
                }
                else
                {
                    product9 = lerp(saturate(product13 + product6), product9, product8);
                }
            }
            else
            {
                factor3 = product8 * (product12 + factor.yz) + product7;
            }

            if (ColorTexMode == 1)
            {
                factor3 = lerp(factor3, product7, product8);
            }
        }
    }
    else
    {
        factor3 = product7;
    }

    if (DitherTestEnable && ColorTexMode == 1 && MacroMode != 0 && !UseRTA)
    {
        factor3 = saturate(product14 + product7);
    }

    float3 blended = lerp(float3(product9, factor3), factor4.xyz * (g_dirtColorParams.y * g_dirtColor.x * sum12 + 1.0),
        product16);
    float value26;
    float2 sum18;

    if (MacroMode == 2)
    {
        float3 product20 = input.texcoord8 * g_macroParamsWorldScale.xyz;

        sum18 = product20.y + product20.xz + value19.xy;
    }
    else if (MacroMode == 1)
    {
        value26 = value19.y;
    }

    float value27;

    if (MacroMode == 2)
    {
        value26 = sum18.y;
    }
    else if (MacroMode == 3)
    {
        value26 = product19.y + (product18.x + product17.y);
    }
    else if (MacroMode == 1)
    {
        value27 = value19.x;
    }

    if (MacroMode == 2)
    {
        value27 = sum18.x;
    }
    else if (MacroMode == 3)
    {
        value27 = product19.x + (product17.x - product18.y * 1.0);
    }

    float4 macroTexSample;

    if (MacroMode != 0)
    {
        float sum19 = value26 + g_tileMacroParams.w - 0.5;
        float sum20 = value27 + g_tileMacroParams.z - 0.5;
        float product22 = (sum20 * value29 - sum19 * value28 + 0.5) * g_tileMacroParams.x;
        float product23 = (sum19 * value29 + sum20 * value28 + 0.5) * g_tileMacroParams.y;

        macroTexSample = macroTex.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, float2(product22, product23),
            float2(ddx(product22), ddx(product23)), float2(ddy(product22), ddy(product23)));

        float sum21 = 1.0 - factor6;

        output.sv_target0.y = saturate(1.0
            - lerp(sum21, sum21 * (product24 * (abs((1.0 - macroTexSample.w) * sum4 - factor8) * 2.0 - 1.0) + 1.0),
            abs(g_macroParams.z)));
    }
    else
    {
        output.sv_target0.y = factor6;
        output.sv_target2.xyz = blended;
    }

    if (MacroMode != 0)
    {
        output.sv_target2.xyz = lerp(blended, blended
            * (product24 * (g_macroTint.xyz * 2.0 * macroTexSample.xyz * 2.0 - 1.0) + 1.0), g_macroParams.y);
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float4 instancingStream = g_instancingStream[value][0];
    float dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));
    float4 instancingStream1 = g_instancingStream[value][1];
    float dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));
    float4 instancingStream2 = g_instancingStream[value][2];
    float dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float2 sum1 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float2 sum3 = float2(input.tangent0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float2 sum5 = float2(input.binormal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float3 value1;

    if (g_writeGBufferVelocityBranch)
    {
        value1 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value1 = 0.0;
    }

    output.sv_position0 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord2 = normalize(float3(dot(instancingStream.xyz, float3(sum, sum1)),
        dot(instancingStream1.xyz, float3(sum, sum1)), dot(instancingStream2.xyz, float3(sum, sum1))));
    output.texcoord3 = normalize(float3(dot(instancingStream.xyz, float3(sum2, sum3)),
        dot(instancingStream1.xyz, float3(sum2, sum3)), dot(instancingStream2.xyz, float3(sum2, sum3))));
    output.texcoord4 = normalize(float3(dot(instancingStream.xyz, float3(sum4, sum5)),
        dot(instancingStream1.xyz, float3(sum4, sum5)), dot(instancingStream2.xyz, float3(sum4, sum5))));
    output.texcoord5 = float3(dotProduct, dotProduct1, dotProduct2);
    output.texcoord6 = float4(value1, 0.5 == g_instancingStream[value][3].w ? 1.0 : 0.0);
    output.texcoord8 = g_instancingStream[value][3].xyz;

    return output;
}

PS_OUTPUT_1 fxo_entry3(PS_INPUT input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT_2 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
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
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);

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

PS_OUTPUT_2 fxo_entry5(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT_2 output;

    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);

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
    }

    return output;
}

VS_OUTPUT_1 fxo_entry6(VS_INPUT_3 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    uint value = uint(input.texcoord4);
    float dotProduct = dot(g_instancingStream[value][1], float4(input.position0.xyz, 1.0));
    float dotProduct1 = dot(g_instancingStream[value][0], float4(input.position0.xyz, 1.0));
    float dotProduct2 = dot(g_instancingStream[value][2], float4(input.position0.xyz, 1.0));
    float4 transformed = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);

    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, ditherTestEnable, g_colorTexMode, g_macroMode, g_useRTA, g_writeGBufferVelocity);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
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
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, ditherTestEnable, g_colorTexMode, g_macroMode, g_useRTA, g_writeGBufferVelocity);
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry3();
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
        VertexShader = compile vs_5 fxo_entry4(g_shadowAlgo);
        PixelShader = compile ps_5 fxo_entry5(alphaTestEnable, g_shadowAlgo);
    }
}

technique ShadowInstanced < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = true; >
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
        VertexShader = compile vs_5 fxo_entry6(g_shadowAlgo);
        PixelShader = compile ps_5 fxo_entry5(alphaTestEnable, g_shadowAlgo);
    }
}

