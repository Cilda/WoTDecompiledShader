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
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float4 g_tileUVScale < bool exposed = true; string groupName = "Tiles Settings"; string xyName = "Tile UV Scale"; > = float4(1.0, 1.0, 0.0, 0.0);
float g_edgeDrawerData < bool exposedRuntime = true; >;
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
float g_displacement < bool exposed = true; string groupName = "Tessellation Settings"; string name = "Displacement"; string control = "Slider"; float4 range = {0, 1, 0.1, 2}; > = 0.2;
float4 g_displacementTileHeightBias < bool exposed = true; string groupName = "Tessellation Settings.Heigh Bias"; string xName = "Tile0 Index"; string yName = "Tile1 Index"; string zName = "Tile2 Index"; string wName = "Blend Index"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 64, 1, 0}; >;
float4 g_displacementTileHeightMul < bool exposed = true; string groupName = "Tessellation Settings.Height Multiplier"; string xName = "Tile0 Index"; string yName = "Tile1 Index"; string zName = "Tile2 Index"; string wName = "Blend Index"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 64, 1, 0}; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_atlasIndexes < bool exposed = true; string groupName = "Tiles Settings"; string xName = "Tile0 Index"; string yName = "Tile1 Index"; string zName = "Tile2 Index"; string wName = "Blend Index"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 64, 1, 0}; >;
float4 g_tile0Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile0 Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile1Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile1 Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile2Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile2 Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_dirtColor < bool exposed = true; string groupName = "Dirt Settings"; string alphaMode = "Alpha"; string xyzName = "Dirt Color"; string xyzControl = "ColorPicker"; string wName = "Gradient"; float4 wRange = {0, 1, 0.05, 2}; > = float4(0.47, 0.43, 0.38, 1.0);
float4 g_dirtParams < bool exposed = true; string groupName = "Dirt Settings"; string xName = "Gloss"; string yName = "Power"; string zName = "Multiplier"; string xyzControl = "Slider"; float4 yRange = {0.1, 100, 0.1, 2}; > = float4(0.1, 20.0, 1.0, 0.0);
float4 g_atlasSizes < bool exposed = true; string groupName = "Tiles Settings"; string xName = "Tile Atlas Width"; string yName = "Tile Atlas Height"; string zName = "Blend Atlas Width"; string wName = "Blend Atlas Height"; float4 range = {0, 64, 1, 0}; > = float4(2.0, 2.0, 8.0, 1.0);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
bool g_applyScreenSpaceMorphing < bool exposed = true; string name = "Apply screen space morphing"; string desc = "Apply screen space morphing for lod transition"; string groupName = "Material Settings.Params"; > = true;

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
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether dither test should be performed"; string groupName = "Dithering"; > = false : [true, false];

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
Texture2D globalTex < bool exposed = true; string groupName = "Texture Maps"; string name = "Global Texture"; string desc = "r - displacement, g - normal y, b - albedo, a - normal x"; >;
texture2D atlasAlbedoHeight < bool exposed = true; string groupName = "Texture Maps"; string name = "Albedo Height Atlas"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.atlas;*_AM.dds"; >;
Texture2D atlasNormalGlossSpec < bool exposed = true; string groupName = "Texture Maps"; string name = "Normal Gloss Spec Atlas"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{atlasAlbedoHeight}_GBMT"; string fileFilter = "*_GBMT.atlas;*_GBMT.dds"; >;
Texture2D atlasMetallicAO < bool exposed = true; string groupName = "Texture Maps"; string name = "Metallic AO Atlas"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{atlasAlbedoHeight}_MAO"; string fileFilter = "*_MAO.atlas;*_MAO.dds"; >;
Texture2D atlasBlend < bool exposed = true; string groupName = "Texture Maps"; string name = "Blend Atlas"; string autoValue = "{atlasAlbedoHeight}_blend"; string fileFilter = "*_blend.png;*_blend.dds"; >;
texture2D dirtMap < bool exposed = true; string groupName = "Dirt Settings"; string name = "Dirt Map"; string fileFilter = "*_DM.dds;*_DM.png"; >;

sampler g_atlasAHSmlSampler = sampler_state
{
    Texture = atlasAlbedoHeight;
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

sampler g_atlasBlendSmlSampler = sampler_state
{
    Texture = atlasBlend;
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

sampler g_dirtSmlSampler = sampler_state
{
    Texture = dirtMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_globalTexSmlSampler = sampler_state
{
    Texture = globalTex;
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
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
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

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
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
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = normalize(mul(float3(sum1, sum2, sum), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(sum3, sum4, sum5), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(sum6 * sum7, sum6 * (sum * sum3 - product), sum6
        * (sum1 * sum4 - product1)), (float3x3)g_world));
    output.texcoord4 = transformed;
    output.texcoord5 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool DitherTestEnable)
{
    PS_OUTPUT output;
    float2 product = input.texcoord0.xy * g_tileUVScale.xy;
    float4 ratio = 1.0 / g_atlasSizes;
    float2 sum = frac(product) * 0.875 + 0.0625;
    float2 product1 = ratio.xy * sum;
    int4 value1 = int4(g_atlasIndexes);
    int2 value2 = int2(g_atlasSizes.xz);
    int4 value3 = value2.xxxy - value1;
    int4 value4 = int4(min(float4(max(-value3, value3)), 1.0));
    uint4 value5 = uint4(max(value1, -value1)) / uint4(max(value2.xxxy, -value2.xxxy));
    int4 value6 = int4(((value1 ^ value2.xxxy) & int(0x80000000)) != 0 ? uint4(-int4(value5)) : value5) * value4
        - value4 + 1;
    float4 value7 = float4(value1 - value2.xxxy * value6);
    float2 sum1 = value7.xy * ratio.x + product1.x;
    float4 value8 = float4(value6);
    float2 sum2 = value8.xy * ratio.y + product1.y;
    float2 product2 = ratio.xz * value7.zw;
    float2 product3 = ratio.yw * value8.zw;
    float2 product4 = sum * ratio.xy;
    float2 product5 = input.texcoord0.zw * ratio.zw;
    float2 product6 = product * ratio.xy;
    bool condition = 2.0 < g_textureQuality.x;
    float product7 = min(g_atlasSizes.y, g_atlasSizes.x)
        * (768.0 / exp2((condition ? g_textureQuality.x - 1.0 : g_textureQuality.x) + g_textureQuality.y));
    float2 product8 = product7 * ddx(product6);
    float2 product9 = product7 * ddy(product6);
    float value9 = max(log2(max(dot(product9, product9), dot(product8, product8))) * 0.5, 0.0);
    float4 atlasAlbedoHeightSample = tex2Dlod(g_atlasAHSmlSampler, float4(float2(sum1.x, sum2.x), 0.0, value9));
    float4 atlasAlbedoHeightSample1 = tex2Dlod(g_atlasAHSmlSampler, float4(float2(sum1.y, sum2.y), 0.0, value9));
    float4 atlasAlbedoHeightSample2 = tex2Dlod(g_atlasAHSmlSampler,
        float4(float2(product4.x + product2.x, product4.y + product3.x), 0.0, value9));
    float4 atlasBlendSample = tex2D(g_atlasBlendSmlSampler, float2(product5.x + product2.y, product5.y + product3.y));
    float product10 = atlasBlendSample.x * atlasAlbedoHeightSample.w;
    float product11 = atlasBlendSample.y * atlasAlbedoHeightSample1.w;
    float product12 = saturate(1.0 - atlasBlendSample.x - atlasBlendSample.y) * atlasAlbedoHeightSample2.w;
    float product13 = product10 * product10;
    float product14 = product11 * product11;
    float product15 = product12 * product12;
    float product16 = product13 * product13;
    float product17 = product14 * product14;
    float product18 = product15 * product15;
    float product19 = product16 * product16;
    float product20 = product17 * product17;
    float product21 = product18 * product18;
    float dotProduct = dot(float3(product19, product20, product21), float3(1.0, 1.0, 1.0));
    float ratio1 = product19 / dotProduct;
    float ratio2 = product20 / dotProduct;
    float4 sum3 = atlasAlbedoHeightSample2 * g_tile2Tint * (product21 / dotProduct)
        + (atlasAlbedoHeightSample * g_tile0Tint * ratio1 + ratio2 * (atlasAlbedoHeightSample1 * g_tile1Tint));
    float4 dirtMapSample = tex2D(g_dirtSmlSampler, product);
    float sum4 = atlasBlendSample.z * 2.0 - 1.0;
    float blended = lerp(1.0 - sum3.w, sum3.w, saturate(sum4 * 10.0));
    float3 blended1 = lerp(sum3.xyz, dirtMapSample.xyz, dirtMapSample.w
        * saturate((sum4 * sum4 - blended) * (g_dirtColor.w * 6.0) + sum4 * sum4));
    float4 globalTexSample = tex2D(g_globalTexSmlSampler, input.texcoord0.zw);
    float sum5 = globalTexSample.z * 2.0;
    float2 sum6 = globalTexSample.yw * 2.0 - 1.0;
    float3 product22 = blended1 * sum5;
    float3 direction = normalize((1.0 - min(dot(sum6.yx, sum6.yx), 1.0)) * input.texcoord1.yzx
        + (sum6.y * input.texcoord2.yzx + sum6.x * input.texcoord3.yzx));

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 product23 = blended1 * sum5;
        float3 sum7 = product23 - 0.5;

        product22 = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum7 + 0.5, product23, min(abs(sum7 * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float3 blended2 = lerp(product22, product22 * 0.24
        / (max(max(max(product22.z, product22.y), product22.x), 0.05) + 0.01), 0.24);
    float dotProduct1 = dot(-g_sunLight.m_dir.yzx, direction);
    float3 product24 = saturate(dotProduct1) * g_sunLight.m_color.xyz * (atlasBlendSample.w * 0.5 + 0.5);
    float factor = saturate(dot(direction.zxy,
        normalize(normalize(g_cameraPos.xyz - input.texcoord4) - g_sunLight.m_dir)));
    float product25 = factor * factor;
    float product26 = product25 * product25;
    float3 product27 = dotProduct1 * (product26 * product26) * g_sunLight.m_color.xyz * 0.05;
    float sum8 = (blended2.x * (product24.x + atlasBlendSample.w * max(dot(g_sh9[0], float4(1.0, direction)), 0.0001))
        + product27.x) * input.texcoord5.w + input.texcoord5.x;
    float sum9 = (blended2.y * (product24.y + atlasBlendSample.w * max(dot(g_sh9[1], float4(1.0, direction)), 0.0001))
        + product27.y) * input.texcoord5.w + input.texcoord5.y;
    float sum10 = (blended2.z * (product24.z + atlasBlendSample.w * max(dot(g_sh9[2], float4(1.0, direction)), 0.0001))
        + product27.z) * input.texcoord5.w + input.texcoord5.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum10 + (sum9 + sum8)) * g_pyrometerParams.xyz
        : float3(sum8, sum9, sum10), 0.0);

    if (DitherTestEnable)
    {
        uint2 value = uint2(input.sv_position0.xy);

        if (g_ditherMultiplier * g_ditherCoeff * 0.01 - g_ditherMap.Load(int3(int2(value & 7u), 0)).x - 0.0001 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.z);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.y);
    float dotProduct = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.y, instancingStreamSample2.y, instancingStreamSample3.y,
        instancingStreamSample1.y));
    float dotProduct1 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.x, instancingStreamSample2.x, instancingStreamSample3.x,
        instancingStreamSample1.x));
    float dotProduct2 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.z, instancingStreamSample2.z, instancingStreamSample3.z,
        instancingStreamSample1.z));
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum7 = sum2 * sum5 - sum * sum4;
    float sum8 = sum * sum3 - sum1 * sum5;
    float sum9 = sum1 * sum4 - sum2 * sum3;
    float sum10 = dotProduct1 - g_fogParams.m_centerPosition.x;
    float sum11 = dotProduct - g_fogParams.m_centerPosition.y;
    float sum12 = dotProduct2 - g_fogParams.m_centerPosition.z;
    float2 value2 = max(saturate((dotProduct2 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((dotProduct1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value3 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value2.y, value2.x) : 0.0;
    float dotProduct3 = dot(float3(sum10, sum11, sum12), float3(sum10, sum11, sum12));
    float product = (0.001 < abs(sum11) ? sum11 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value4 = rsqrt(dotProduct3);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct3 * value4 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value3);

    output.sv_position0 = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_viewProjMat);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = normalize(sum * instancingStreamSample3.xyz
        + (sum1 * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum2));
    output.texcoord2 = normalize(sum5 * instancingStreamSample3.xyz
        + (sum3 * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum4));
    output.texcoord3 = normalize(sum6 * sum9 * instancingStreamSample3.xyz
        + (sum6 * sum7 * instancingStreamSample.xyz + instancingStreamSample2.xyz * (sum6 * sum8)));
    output.texcoord4 = float3(dotProduct1, dotProduct, dotProduct2);
    output.texcoord5 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_viewProjMat);

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    output.sv_target0 = g_edgeDrawerData;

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
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable);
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
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable);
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

