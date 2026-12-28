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
float4 g_fadeParams < bool exposed = true; >;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_atlasIndexes < bool exposed = true; string groupName = "Tiles Settings"; string xName = "Tile0 Index"; string yName = "Tile1 Index"; string zName = "Tile2 Index"; string wName = "Blend Index"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 64, 1, 0}; >;
float4 g_tile0Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile0 Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile1Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile1 Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile2Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile2 Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_dirtColor < bool exposed = true; string groupName = "Dirt Settings"; string alphaMode = "Alpha"; string xyzName = "Dirt Color"; string xyzControl = "ColorPicker"; string wName = "Gradient"; float4 wRange = {0, 1, 0.05, 2}; > = float4(0.47, 0.43, 0.38, 1.0);
float4 g_dirtParams < bool exposed = true; string groupName = "Dirt Settings"; string xName = "Gloss"; string yName = "Power"; string zName = "Multiplier"; string xyzControl = "Slider"; float4 yRange = {0.1, 100, 0.1, 2}; > = float4(0.1, 20.0, 1.0, 0.0);
float4 g_atlasSizes < bool exposed = true; string groupName = "Tiles Settings"; string xName = "Tile Atlas Width"; string yName = "Tile Atlas Height"; string zName = "Blend Atlas Width"; string wName = "Blend Atlas Height"; float4 range = {0, 64, 1, 0}; > = float4(4.0, 4.0, 8.0, 4.0);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
bool g_applyScreenSpaceMorphing < bool exposed = true; string name = "Apply screen space morphing"; string desc = "Apply screen space morphing for lod transition"; string groupName = "Material Settings.Params"; > = true;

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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];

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
Texture2D texRandom;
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
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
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
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler smpRandomSampler = sampler_state
{
    Texture = texRandom;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float2 texcoord7 : TEXCOORD7;
};

struct PS_OUTPUT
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

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float3 direction = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)g_world).yzx);
    float dotProduct = dot(-g_sunLight.m_dir.yzx, direction);
    float factor = saturate(dot(direction.zxy, normalize(normalize(g_cameraPos.xyz - transformed) - g_sunLight.m_dir)));
    float product = factor * factor;
    float product1 = product * product;
    float value2 = max(dot(g_sh9[0], float4(1.0, direction)), 0.0001);
    float value3 = max(dot(g_sh9[1], float4(1.0, direction)), 0.0001);
    float value4 = max(dot(g_sh9[2], float4(1.0, direction)), 0.0001);
    bool condition = 2.0 < g_textureQuality.x;
    float4 factor1 = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value5 = max(factor1.yw, factor1.xz);
    float3 sum = transformed - g_cameraPos.xyz;
    float value6 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value5.y, value5.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float dotProduct1 = dot(sum, sum);
    float product2 = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float value7 = rsqrt(dotProduct1);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct1 * value7 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value6);
    float sum1 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product3 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition1 = 0.0 != g_localFogForwardEnable.x;
    int4 value8 = int4(g_atlasIndexes);
    int2 value9 = int2(g_atlasSizes.xz);
    uint4 value10 = uint4(max(value8, -value8)) / uint4(max(value9.xxxy, -value9.xxxy));
    int4 value11 = value9.xxxy - value8;
    int4 value12 = int4(min(float4(max(-value11, value11)), 1.0));
    int4 value13 = int4(((value8 ^ value9.xxxy) & int(0x80000000)) != 0 ? uint4(-int4(value10)) : value10) * value12
        - value12 + 1;
    float4 ratio1 = 1.0 / g_atlasSizes;
    float4 value15 = float4(value13);
    float4 value14 = float4(value8 - value9.xxxy * value13);
    float2 product6 = input.texcoord1 * ratio1.zw;
    float2 product4 = ratio1.xz * value14.xw;
    float2 product5 = ratio1.yw * value15.xw;

    output.sv_position0 = mul(float4(transformed, 1.0), g_viewProjMat);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = dotProduct * g_sunLight.m_color.xyz;
    output.texcoord2 = dotProduct * (product1 * product1) * g_sunLight.m_color.xyz * 0.05;
    output.texcoord3 = float4(value2, value3, value4, 768.0
        / exp2((condition ? g_textureQuality.x - 1.0 : g_textureQuality.x) + g_textureQuality.y)
        * min(g_atlasSizes.y, g_atlasSizes.x));
    output.texcoord4 = float4(condition1 ? product3 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product3, condition1 ? sum1 * g_localFogForwardParams.w : sum1);
    output.texcoord5 = float4(product4.x, product5.x, value14.y * ratio1.x, value15.y * ratio1.y);
    output.texcoord6 = float4(ratio1.x * value14.z, ratio1.y * value15.z, product6.x + product4.y, product6.y
        + product5.y);
    output.texcoord7 = input.texcoord0 * g_fadeParams.w;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input9 : SV_IsFrontFace, uniform bool AlphaTestEnable)
{
    PS_OUTPUT output;
    float2 ratio = 1.0 / g_atlasSizes.xy;
    float2 product = ratio * input.texcoord0.xy;
    float2 product1 = ddx(product) * input.texcoord3.w;
    float2 product2 = ddy(product) * input.texcoord3.w;
    float value = max(log2(max(dot(product2, product2), dot(product1, product1))) * 0.5, 0.0);
    float2 product3 = (frac(input.texcoord0.xy) * 0.875 + 0.0625) * ratio;
    float4 sum = product3.xyxy + input.texcoord5;
    float4 atlasAlbedoHeightSample = tex2Dlod(g_atlasAHSmlSampler, float4(product3 + input.texcoord6.xy, 0.0, value));
    float4 product4 = atlasAlbedoHeightSample * g_tile2Tint;
    float4 atlasAlbedoHeightSample1 = tex2Dlod(g_atlasAHSmlSampler, float4(sum.xy, 0.0, value));
    float4 atlasAlbedoHeightSample2 = tex2Dlod(g_atlasAHSmlSampler, float4(sum.zw, 0.0, value));
    float4 product5 = atlasAlbedoHeightSample1 * g_tile0Tint;
    float4 atlasBlendSample = tex2D(g_atlasBlendSmlSampler, input.texcoord6.zw);
    float product6 = atlasAlbedoHeightSample1.w * atlasBlendSample.x;
    float product7 = atlasAlbedoHeightSample2.w * atlasBlendSample.y;
    float product8 = atlasAlbedoHeightSample.w * saturate(1.0 - atlasBlendSample.x - atlasBlendSample.y);
    float product9 = product6 * product6;
    float product10 = product7 * product7;
    float product11 = product8 * product8;
    float product12 = product9 * product9;
    float product13 = product10 * product10;
    float product14 = product11 * product11;
    float product15 = product12 * product12;
    float product16 = product13 * product13;
    float product17 = product14 * product14;
    float dotProduct = dot(float3(product15, product16, product17), float3(1.0, 1.0, 1.0));
    float4 sum1 = product4 * (product17 / dotProduct)
        + (product5 * (product15 / dotProduct) + atlasAlbedoHeightSample2 * g_tile1Tint * (product16 / dotProduct));
    float sum2 = atlasBlendSample.z * 2.0 - 1.0;
    float blended = lerp(1.0 - sum1.w, sum1.w, saturate(sum2 * 10.0));
    float4 dirtMapSample = tex2D(g_dirtSmlSampler, input.texcoord0.xy);
    float3 blended1 = lerp(sum1.xyz, dirtMapSample.xyz,
        saturate((sum2 * sum2 - blended) * (g_dirtColor.w * 6.0) + sum2 * sum2) * dirtMapSample.w);
    float3 blended2 = lerp(blended1, blended1 * 0.24 / (max(blended1.x, 0.05) + 0.01), 0.24);
    float value1 = input9 ? 1.0 : -1.0;

    output.sv_target0 = float4((blended2
        * (saturate(value1 * input.texcoord1) * (atlasBlendSample.w * 0.5 + 0.5) + atlasBlendSample.w
        * input.texcoord3.xyz) + input.texcoord2) * input.texcoord4.w + input.texcoord4.xyz, 0.0);

    if (AlphaTestEnable)
    {
        if (saturate(tex2D(smpRandomSampler, input.texcoord7).x + g_fadeParams.z) - float(alphaReference)
            * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float4 instancingStream = g_instancingStream[value][1];
    float dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));
    float4 instancingStream1 = g_instancingStream[value][0];
    float dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));
    float4 instancingStream2 = g_instancingStream[value][2];
    float dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float3 direction = normalize(float3(dot(instancingStream.xyz, float3(sum, sum1, sum2)),
        dot(instancingStream2.xyz, float3(sum, sum1, sum2)), dot(instancingStream1.xyz, float3(sum, sum1, sum2))));
    float dotProduct3 = dot(-g_sunLight.m_dir.yzx, direction);
    float sum3 = g_cameraPos.x - dotProduct1;
    float factor = saturate(dot(direction.zxy,
        normalize(normalize(float3(sum3, g_cameraPos.y - dotProduct, g_cameraPos.z - dotProduct2))
        - g_sunLight.m_dir)));
    float product = factor * factor;
    float product1 = product * product;
    float value1 = max(dot(g_sh9[0], float4(1.0, direction)), 0.0001);
    float value2 = max(dot(g_sh9[1], float4(1.0, direction)), 0.0001);
    float value3 = max(dot(g_sh9[2], float4(1.0, direction)), 0.0001);
    bool condition = 2.0 < g_textureQuality.x;
    float sum4 = dotProduct1 - g_cameraPos.x;
    float sum5 = dotProduct - g_cameraPos.y;
    float sum6 = dotProduct2 - g_cameraPos.z;
    float2 value4 = max(saturate((dotProduct2 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((dotProduct1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value5 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value4.y, value4.x) : 0.0;
    float dotProduct4 = dot(float3(sum4, sum5, sum6), float3(sum4, sum5, sum6));
    float product2 = (0.001 < abs(sum5) ? sum5 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float value6 = rsqrt(dotProduct4);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct4 * value6 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value5);
    float sum7 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product3 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition1 = 0.0 != g_localFogForwardEnable.x;
    int4 value7 = int4(g_atlasIndexes);
    int2 value8 = int2(g_atlasSizes.xz);
    uint4 value9 = uint4(max(value7, -value7)) / uint4(max(value8.xxxy, -value8.xxxy));
    int4 value10 = value8.xxxy - value7;
    int4 value11 = int4(min(float4(max(-value10, value10)), 1.0));
    int4 value12 = int4(((value7 ^ value8.xxxy) & int(0x80000000)) != 0 ? uint4(-int4(value9)) : value9) * value11
        - value11 + 1;
    float4 ratio1 = 1.0 / g_atlasSizes;
    float4 value14 = float4(value12);
    float4 value13 = float4(value7 - value8.xxxy * value12);
    float2 product6 = input.texcoord1 * ratio1.zw;
    float2 product4 = ratio1.xz * value13.xw;
    float2 product5 = ratio1.yw * value14.xw;

    output.sv_position0 = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_viewProjMat);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = dotProduct3 * g_sunLight.m_color.xyz;
    output.texcoord2 = dotProduct3 * (product1 * product1) * g_sunLight.m_color.xyz * 0.05;
    output.texcoord3 = float4(value1, value2, value3, min(g_atlasSizes.y, g_atlasSizes.x)
        * (768.0 / exp2((condition ? g_textureQuality.x - 1.0 : g_textureQuality.x) + g_textureQuality.y)));
    output.texcoord4 = float4(condition1 ? product3 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product3, condition1 ? sum7 * g_localFogForwardParams.w : sum7);
    output.texcoord5 = float4(product4.x, product5.x, value13.y * ratio1.x, value14.y * ratio1.y);
    output.texcoord6 = float4(ratio1.x * value13.z, ratio1.y * value14.z, product6.x + product4.y, product6.y
        + product5.y);
    output.texcoord7 = input.texcoord0 * g_fadeParams.w;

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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable);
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable);
    }
}

