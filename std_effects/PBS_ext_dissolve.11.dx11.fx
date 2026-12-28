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
bool g_enableDissolve < bool exposed = true; string name = "Enable Dissolve"; string groupName = "Dissolve"; string control = "Checkbox"; >;
float g_dissolveFactor < bool exposed = true; string name = "Factor"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveEdgeThreshold < bool exposed = true; string name = "Edge Width"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-1, 1, 0.001, 3}; > = 0.1;
float g_dissolveGradientShift < bool exposed = true; string name = "Gradient Shift"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-1, 1, 0.001, 3}; >;
float g_dissolveUV1OffsetX < bool exposed = true; string name = "Phase Map Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveUV1OffsetY < bool exposed = true; string name = "Phase Map Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveMapScale < bool exposed = true; string name = "Phase Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.001, 3}; > = 1.0;
float g_dissolveUV2OffsetX < bool exposed = true; string name = "Distortion Map Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveUV2OffsetY < bool exposed = true; string name = "Distortion Map Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveMapScaleUV2 < bool exposed = true; string name = "Distortion Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.001, 3}; > = 1.0;
bool g_edgeGradient < bool exposed = true; string name = "Use Gradient Map"; string groupName = "Dissolve"; >;
bool g_use2ndNoiseMap < bool exposed = true; string name = "Use Distortion Map"; string groupName = "Dissolve"; >;
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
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
selection int g_vertexColorMode < bool exposed = true; string name = "Vertex color mode"; string desc = "Vertex color mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Disabled',							   0);('Vertex animation deferred',			   1);('Height based alpha test',			   2);('Vertex AO',							   3);('Vertex animation forward and deferred', 4);"; > = 0 : [0, 1, 2, 3, 4];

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
Texture2D g_edgeGradMap < bool exposed = true; string name = "Edge Grad Map"; string groupName = "Dissolve"; string fileFilter = "*_GRAD.dds"; >;
Texture2D g_dissolveDetailMap < bool exposed = true; string name = "Phase Map"; string groupName = "Dissolve"; >;
Texture2D g_dissolveRegionsMap < bool exposed = true; string name = "Distortion Map"; string groupName = "Dissolve"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_edgeGradMapSampler = sampler_state
{
    Texture = g_edgeGradMap;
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

sampler metallicGlossSmlSampler = sampler_state
{
    Texture = metallicGlossMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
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
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    float sum4 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float3 direction = normalize(mul(float3(sum5, sum6, sum4), (float3x3)g_world));
    float sum10 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum11 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum12 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum13 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product4 = sum5 * sum12;
    float product5 = sum6 * sum10;
    float sum14 = sum6 * sum12 - sum4 * sum11;
    bool condition = 0.0 != g_fogParams.m_colorEdgeFog.w;

    output.texcoord0 = input.texcoord0;
    output.texcoord1 = direction;
    output.texcoord2 = normalize(mul(float3(sum10, sum11, sum12), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(sum13 * sum14, sum13 * (sum4 * sum10 - product4), sum13
        * (sum5 * sum11 - product5)), (float3x3)g_world));

    float sum9;
    float2 sum8;
    float3 transformed1;

    if (VertexColorMode == 4)
    {
        float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
        float3 sum = normalize(transformed) * length(transformed) + g_world[3].xyz;
        float sum1 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum, sum1.xxx);
        float product = g_windParams.p1.x * 0.05;
        float2 sum2 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum3 = frac((frac((sum1 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum2) * 2.0) * (abs(sum2) * abs(sum2));
        float2 product2 = (3.0 - abs(sum3) * 2.0) * (abs(sum3) * abs(sum3));
        float3 sum7 = (product1.y + product1.x) * (direction * (input.color0.x * g_vertexAnimationParams.y)) + sum;
        float product3 = saturate(1.0 - input.color0.z) * (product2.y + product2.x);

        sum9 = product3 * g_vertexAnimationParams.x + sum7.y;
        sum8 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum7.xz;
    }
    else
    {
        transformed1 = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
        sum9 = transformed1.y;
        sum8 = transformed1.xz;
    }

    float4 factor = saturate((sum8.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float value1 = max(value.y, value.x);
    float sum16 = sum9 - g_fogParams.m_centerPosition.y;
    float2 sum15 = sum8 - g_fogParams.m_centerPosition.xz;
    float dotProduct1 = dot(float3(sum15.x, sum16, sum15.y), float3(sum15.x, sum16, sum15.y));
    float product6 = (0.001 < abs(sum16) ? sum16 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float product7 = (1.0 - exp2(-product6)) * g_fogParamsView.x;
    float value2 = min(exp2(-(max(dotProduct1 * rsqrt(dotProduct1) - g_fogParams.m_densityHeightFalloffDistance.z, 0.0)
        * (product7 / product6))), 1.0);

    if (VertexColorMode != 4)
    {
        output.sv_position0 = mul(float4(transformed1, 1.0), g_viewProjMat);
    }
    else
    {
        output.sv_position0 = mul(float4(float3(sum8.x, sum9, sum8.y), 1.0), g_viewProjMat);
        output.texcoord4 = float3(sum8.x, sum9, sum8.y);
    }

    if (VertexColorMode != 4)
    {
        output.texcoord4 = transformed1;
    }

    float blended = lerp(1.0 - value2, 1.0, condition ? value1
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum9 * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0);

    output.texcoord5 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input7 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable)
{
    PS_OUTPUT output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
    float2 value1 = g_enableAO ? metallicGlossMapSample.xz : float2(1.0, metallicGlossMapSample.y);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float sum2 = 1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0);
    float3 direction = normalize(sqrt(sum2) * ((input7 ? 1.0 : -1.0) * input.texcoord1.yzx)
        + (sum * input.texcoord2.yzx + sum1 * input.texcoord3.yzx));
    float3 blended = lerp(diffuseMapSample.xyz, g_tintColor.xyz, (1.0 - diffuseMapSample.w)
        * (g_useTintColor ? 1.0 : 0.0));

    if (DitherTestEnable)
    {
        uint2 value = uint2(input.sv_position0.xy);

        if (g_ditherMultiplier * g_ditherCoeff * 0.01 - g_ditherMap.Load(int3(int2(value & 7u), 0)).x - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569
            - 1e-08 < 0.0)
        {
            discard;
        }
    }

    if (g_enableDissolve)
    {
        float dissolveRegionsMapX;

        if (g_use2ndNoiseMap)
        {
            dissolveRegionsMapX = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                float2((input.texcoord0.x + g_dissolveUV2OffsetX) * g_dissolveMapScaleUV2,
                (input.texcoord0.y + g_dissolveUV2OffsetY) * g_dissolveMapScaleUV2)).x;
        }
        else
        {
            dissolveRegionsMapX = 1.0;
        }

        float sum3 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
            float2((input.texcoord0.x + g_dissolveUV1OffsetX) * g_dissolveMapScale,
            (input.texcoord0.y + g_dissolveUV1OffsetY) * g_dissolveMapScale)).x + g_dissolveFactor;

        if (1.0 - (sum3 - dissolveRegionsMapX * g_dissolveEdgeThreshold) < 0.0)
        {
            discard;
        }

        if (g_edgeGradient)
        {
            float4 edgeGradMapSample = tex2Dlod(g_edgeGradMapSampler,
                float4(float2(sum3 + g_dissolveGradientShift, 0.5), 0.0, 0.0));

            blended = pow(lerp(pow(blended, g_gammaCorrection.x), pow(edgeGradMapSample.xyz, g_gammaCorrection.x),
                edgeGradMapSample.w), g_gammaCorrection.y);
        }
    }

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 sum4 = blended - 0.5;

        blended = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum4 + 0.5, blended, min(abs(sum4 * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float3 blended1 = lerp(blended, value1.y * blended / (max(max(max(blended.z, blended.y), blended.x), 0.05) + 0.01),
        value1.y);
    float3 product = blended1 * saturate(dot(-g_sunLight.m_dir.yzx, direction)) * g_sunLight.m_color.xyz;
    float sum5 = value1.x * (product.x + blended1.x * max(dot(g_sh9[0], float4(1.0, direction)), 0.0001))
        * input.texcoord5.w + input.texcoord5.x;
    float sum6 = value1.x * (product.y + blended1.y * max(dot(g_sh9[1], float4(1.0, direction)), 0.0001))
        * input.texcoord5.w + input.texcoord5.y;
    float sum7 = value1.x * (product.z + blended1.z * max(dot(g_sh9[2], float4(1.0, direction)), 0.0001))
        * input.texcoord5.w + input.texcoord5.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum7 + (sum6 + sum5)) * g_pyrometerParams.xyz
        : float3(sum5, sum6, sum7), 0.0);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.z);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.y);
    float3 sum = input.position0.z * instancingStreamSample3.xyz
        + (input.position0.x * instancingStreamSample.xyz + instancingStreamSample2.xyz * input.position0.y);
    float sum6 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum7 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float3 direction = normalize(sum6 * instancingStreamSample3.xyz
        + (sum7 * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum8));
    float sum12 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum13 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum14 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum15 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum16 = sum8 * sum14 - sum6 * sum13;
    float sum17 = sum6 * sum12 - sum7 * sum14;
    float sum18 = sum7 * sum13 - sum8 * sum12;
    bool condition = 0.0 != g_fogParams.m_colorEdgeFog.w;

    output.texcoord0 = input.texcoord0;
    output.texcoord1 = direction;
    output.texcoord2 = normalize(sum14 * instancingStreamSample3.xyz
        + (sum12 * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum13));
    output.texcoord3 = normalize(sum15 * sum18 * instancingStreamSample3.xyz
        + (sum15 * sum16 * instancingStreamSample.xyz + instancingStreamSample2.xyz * (sum15 * sum17)));

    float sum11;
    float2 sum10;
    float3 sum5;

    if (VertexColorMode == 4)
    {
        float product = g_windParams.p1.x * 0.05;
        float3 sum1 = normalize(sum) * length(sum) + instancingStreamSample1.xyz;
        float sum2 = dot(instancingStreamSample1.xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum1, sum2.xxx);
        float2 sum3 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum4 = frac((frac((sum2 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum3) * 2.0) * (abs(sum3) * abs(sum3));
        float2 product2 = (3.0 - abs(sum4) * 2.0) * (abs(sum4) * abs(sum4));
        float3 sum9 = (product1.y + product1.x) * (direction * (input.color0.x * g_vertexAnimationParams.y)) + sum1;
        float product3 = saturate(1.0 - input.color0.z) * (product2.y + product2.x);

        sum11 = product3 * g_vertexAnimationParams.x + sum9.y;
        sum10 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum9.xz;
    }
    else
    {
        sum5 = instancingStreamSample1.xyz + sum;
        sum11 = sum5.y;
        sum10 = sum5.xz;
    }

    float4 factor = saturate((sum10.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value2 = max(factor.yw, factor.xz);
    float value3 = max(value2.y, value2.x);
    float sum20 = sum11 - g_fogParams.m_centerPosition.y;
    float2 sum19 = sum10 - g_fogParams.m_centerPosition.xz;
    float dotProduct1 = dot(float3(sum19.x, sum20, sum19.y), float3(sum19.x, sum20, sum19.y));
    float product4 = (0.001 < abs(sum20) ? sum20 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float product5 = (1.0 - exp2(-product4)) * g_fogParamsView.x;
    float value4 = min(exp2(-(max(dotProduct1 * rsqrt(dotProduct1) - g_fogParams.m_densityHeightFalloffDistance.z, 0.0)
        * (product5 / product4))), 1.0);

    if (VertexColorMode != 4)
    {
        output.sv_position0 = mul(float4(sum5, 1.0), g_viewProjMat);
    }
    else
    {
        output.sv_position0 = mul(float4(float3(sum10.x, sum11, sum10.y), 1.0), g_viewProjMat);
        output.texcoord4 = float3(sum10.x, sum11, sum10.y);
    }

    if (VertexColorMode != 4)
    {
        output.texcoord4 = sum5;
    }

    float blended = lerp(1.0 - value4, 1.0, condition
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum11 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * value3 : 0.0);

    output.texcoord5 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT_1 output;

    if (VertexColorMode == 4)
    {
        float value = float(input.normal0 >> 16u & 255u);
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
        float3 sum2 = normalize(transformed) * length(transformed) + g_world[3].xyz;
        float sum3 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum2, sum3.xxx);
        float product = g_windParams.p1.x * 0.05;
        float2 sum4 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum5 = frac((frac((sum3 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum4) * 2.0) * (abs(sum4) * abs(sum4));
        float2 product2 = (3.0 - abs(sum5) * 2.0) * (abs(sum5) * abs(sum5));
        float3 sum6 = (product1.y + product1.x)
            * (normalize(mul(float3(sum, sum1, value * 0.007874016 - 1.0), (float3x3)g_world))
            * (input.color0.x * g_vertexAnimationParams.y)) + sum2;
        float product3 = saturate(1.0 - input.color0.z) * (product2.y + product2.x);
        float2 sum7 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum6.xz;

        output.sv_position0 = mul(float4(float3(sum7.x, product3 * g_vertexAnimationParams.x + sum6.y, sum7.y), 1.0),
            g_viewProjMat);
    }
    else
    {
        output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_viewProjMat);
    }

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry0(g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable);
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry2(g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable);
    }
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
        VertexShader = compile vs_4_0 fxo_entry3(g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

