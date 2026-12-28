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
float g_edgeDrawerData < bool exposedRuntime = true; >;
bool g_enableVAT < bool exposed = true; string groupName = "VATParam"; string name = "Enable VAT"; string control = "Checkbox"; > = true;
int g_timeMode < bool exposed = true; string groupName = "VATParam"; string name = "Time Mode"; string control = "ComboBox"; string values = "('Manual Oneshot', 0);
('Manual Cycled', 1);
('Loop', 2);
('Sequences', 3);"; >;
float g_AnimationDuration < bool exposed = true; string groupName = "VATParam"; string name = "Anim duration"; > = 10.0;
float g_AnimationTime < bool exposed = true; string groupName = "VATParam"; string name = "Anim time"; string control = "Slider"; float4 range = {0, 1, 0.001, 4}; > = 1.0;
float4 g_timeRandomizationParams < bool exposed = true; string groupName = "VATParam.Randomization"; string xName = "Enable Time Offset"; string xControl = "CheckBox"; string yName = "Offset Interval Start"; float4 yRange = {0, 1, 0.001, 4}; string zName = "Offset Interval End"; float4 zRange = {0, 1, 0.001, 4}; > = float4(0.0, 0.0, 1.0, 0.0);
float3 g_sequence_0 < bool exposed = true; string groupName = "Sequences"; string xyName = "0) Frame Range"; string zName = "0) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(0.0, 99.0, 0.0);
float g_cursor_0 < bool exposed = true; >;
float3 g_sequence_1 < bool exposed = true; string groupName = "Sequences"; string xyName = "1) Frame Range"; string zName = "1) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(100.0, 199.0, 0.0);
float g_cursor_1 < bool exposed = true; >;
float3 g_sequence_2 < bool exposed = true; string groupName = "Sequences"; string xyName = "2) Frame Range"; string zName = "2) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(200.0, 299.0, 0.0);
float g_cursor_2 < bool exposed = true; >;
float3 g_sequence_3 < bool exposed = true; string groupName = "Sequences"; string xyName = "3) Frame Range"; string zName = "3) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(300.0, 399.0, 0.0);
float g_cursor_3 < bool exposed = true; >;
float3 g_sequence_4 < bool exposed = true; string groupName = "Sequences"; string xyName = "4) Frame Range"; string zName = "4) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(400.0, 499.0, 0.0);
float g_cursor_4 < bool exposed = true; >;
float3 g_sequence_5 < bool exposed = true; string groupName = "Sequences"; string xyName = "5) Frame Range"; string zName = "5) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(500.0, 599.0, 0.0);
float g_cursor_5 < bool exposed = true; >;
float3 g_sequence_6 < bool exposed = true; string groupName = "Sequences"; string xyName = "6) Frame Range"; string zName = "6) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(600.0, 699.0, 0.0);
float g_cursor_6 < bool exposed = true; >;
float3 g_sequence_7 < bool exposed = true; string groupName = "Sequences"; string xyName = "7) Frame Range"; string zName = "7) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(700.0, 799.0, 0.0);
float g_cursor_7 < bool exposed = true; >;
float3 g_sequence_8 < bool exposed = true; string groupName = "Sequences"; string xyName = "8) Frame Range"; string zName = "8) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(800.0, 899.0, 0.0);
float g_cursor_8 < bool exposed = true; >;
float3 g_sequence_9 < bool exposed = true; string groupName = "Sequences"; string xyName = "9) Frame Range"; string zName = "9) Blend Mode"; string zControl = "ComboBox"; string zValues = "('Loop', 0); 						('Cut', 1); 	                    ('Clamp', 2);"; string zDesc = "Controls how the blend with the next sequence when this sequence reaches it's end."; > = float3(900.0, 999.0, 0.0);
float g_cursor_9 < bool exposed = true; >;
float g_current_sequence < bool exposed = true; >;
float g_last_sequence < bool exposed = true; >;
float g_blendTime < bool exposed = true; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < bool exposed = true; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
bool g_enableTransmission < bool exposed = true; string name = "Use Transmission"; string groupName = "Material Settings.Params"; >;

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
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether dither test should be performed"; string groupName = "Dithering"; > = false : [true, false];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];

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
Texture2D g_posTexture < bool exposed = true; string name = "Position texture"; string groupName = "VATParam"; string fileFilter = "*_POS_VAT.dds;"; >;
Texture2D g_rotTexture < bool exposed = true; string name = "Rotation texture"; string groupName = "VATParam"; string fileFilter = "*_ROT_VAT.dds;"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;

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
        MipLODBias = 0.0;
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
        MipLODBias = 0.0;
    };
};

uint4 fxo_size_g_rotTexture_uint(uint level)
{
    uint fxo_width, fxo_height, fxo_levels;
    g_rotTexture.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return uint4(fxo_width, fxo_height, 0u, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 normal0 : NORMAL0;
    float3 tangent0 : TANGENT0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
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
    float value87;
    float3 value83, value84, value85, transformed, value86;
    float4 value82;

    if (g_enableVAT)
    {
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
        float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
        float product = sum6 * (sum1 * sum5 - sum2 * sum4);
        float product1 = sum6 * (sum2 * sum3 - sum * sum5);
        float product2 = sum6 * (sum * sum4 - sum1 * sum3);
        bool condition = 0.5 < g_timeRandomizationParams.x;
        float value = frac(sin(dot((float(g_objectID) * 2.3283064e-10).xxx, float3(127.1, 311.7, 783.089)))
            * 43758.547);
        float sum7 = g_timeRandomizationParams.z - g_timeRandomizationParams.y;
        float sum8 = (condition ? value * (sum7 < 0.0 ? sum7 + 1.0 : sum7) * g_AnimationDuration
            + g_timeRandomizationParams.y : 0.0) + g_time.x;
        uint4 rotTextureSize = fxo_size_g_rotTexture_uint(0u);
        float value75, value72, value73, value74;
        float3 value71;

        if (g_timeMode != 3)
        {
            bool condition1 = g_timeMode == 2;
            float value1 = condition1 ? frac(sum8 / g_AnimationDuration) : g_AnimationTime;
            float value2 = float(rotTextureSize.y + 0xffffffffu);
            float2 value3 = float2(rotTextureSize.xy);
            float value4 = g_timeMode != 0 ? value1 : saturate(value1) * value2 / value3.y;
            float sum9 = value4 + 1.0 / (value2 + 1.0);
            float value5 = condition1 ? value2 * frac(value4) : value2 * saturate(value4);
            int value6 = int(value3.x * input.texcoord1.x);
            int value7 = int(value5);
            int value8 = int(condition1 ? value2 * frac(sum9) : value2 * saturate(sum9));
            float value9 = frac(value5);
            float4 rotTextureSample = g_rotTexture.Load(int3(value6, value7, 0));
            uint value10 = asuint(rotTextureSample.x) >> 30u;
            float sum10 = float(asuint(rotTextureSample.x) & 1023u) * 0.0013824176 - 0.7071066;
            float sum11 = float(asuint(rotTextureSample.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
            float sum12 = float(asuint(rotTextureSample.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
            float value11 = sqrt(1.0 - sum10 * sum10 - sum11 * sum11 - sum12 * sum12);

            if (value10 != 0u)
            {
                if (value10 != 1u)
                {
                    if (value10 != 2u)
                    {
                        float next = value11;

                        value11 = sum12;
                        sum12 = next;
                    }

                    float next1 = value11;

                    value11 = sum11;
                    sum11 = next1;
                }

                float next2 = value11;

                value11 = sum10;
                sum10 = next2;
            }

            float4 rotTextureSample1 = g_rotTexture.Load(int3(value6, value8, 0));
            uint value12 = asuint(rotTextureSample1.x) >> 30u;
            float sum13 = float(asuint(rotTextureSample1.x) & 1023u) * 0.0013824176 - 0.7071066;
            float sum14 = float(asuint(rotTextureSample1.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
            float sum15 = float(asuint(rotTextureSample1.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
            float value13 = sqrt(1.0 - sum13 * sum13 - sum14 * sum14 - sum15 * sum15);

            if (value12 != 0u)
            {
                if (value12 != 1u)
                {
                    if (value12 != 2u)
                    {
                        float next3 = value13;

                        value13 = sum15;
                        sum15 = next3;
                    }

                    float next4 = sum14;

                    sum14 = value13;
                    value13 = next4;
                }

                float next5 = value13;

                value13 = sum13;
                sum13 = next5;
            }

            float dotProduct = dot(float4(value11, sum10, sum11, sum12), float4(value13, sum13, sum14, sum15));
            float value14 = dotProduct >= 0.0 ? 1.0 : -1.0;
            float value15 = min(abs(dotProduct), 1.0);
            float sum16 = 1.0 - value9;
            bool condition2 = value15 < 1.0;
            float product3 = sqrt(1.0 - value15)
                * (((0.074261 - value15 * 0.0187293) * value15 - 0.2121144) * value15 + 1.5707288);
            float ratio = 1.0 / sqrt(1.0 - value15 * value15);
            float value16 = condition2 ? ratio * sin(product3 * sum16) : value9;
            float value17 = condition2 ? ratio * sin(product3 * value9) : sum16;

            value71 = lerp(g_posTexture.Load(int3(value6, value7, 0)).xyz,
                g_posTexture.Load(int3(value6, value8, 0)).xyz, value9);
            value75 = value16 * sum12 + value14 * (sum15 * value17);
            value72 = value16 * value11 + value14 * (value13 * value17);
            value73 = value16 * sum10 + value14 * (sum13 * value17);
            value74 = value16 * sum11 + value14 * (sum14 * value17);
        }
        else
        {
            uint value18 = uint(min(max(g_current_sequence, 0.0), 9.0));
            uint value19 = uint(min(max(g_last_sequence, 0.0), 9.0));
            bool condition3 = value18 == 8u;
            bool condition4 = value18 == 7u;
            bool condition5 = value18 == 6u;
            bool condition6 = value18 == 5u;
            bool condition7 = value18 == 4u;
            bool condition8 = value18 == 3u;
            bool condition9 = value18 == 2u;
            bool condition10 = value18 == 1u;
            bool condition11 = value18 == 0u;
            float3 value20 = condition4 ? g_sequence_7 : condition3 ? g_sequence_8 : g_sequence_9;
            float3 value21 = condition11 ? g_sequence_0 : condition10 ? g_sequence_1 : condition9 ? g_sequence_2
                : condition8 ? g_sequence_3 : condition7 ? g_sequence_4 : condition6 ? g_sequence_5 : condition5
                ? g_sequence_6 : value20;
            float value22 = condition4 ? g_cursor_7 : condition3 ? g_cursor_8 : g_cursor_9;
            float value23 = condition11 ? g_cursor_0 : condition10 ? g_cursor_1 : condition9 ? g_cursor_2 : condition8
                ? g_cursor_3 : condition7 ? g_cursor_4 : condition6 ? g_cursor_5 : condition5 ? g_cursor_6 : value22;
            bool condition12 = value19 == 8u;
            bool condition13 = value19 == 7u;
            bool condition14 = value19 == 6u;
            bool condition15 = value19 == 5u;
            bool condition16 = value19 == 4u;
            bool condition17 = value19 == 3u;
            bool condition18 = value19 == 2u;
            bool condition19 = value19 == 1u;
            bool condition20 = value19 == 0u;
            float3 value24 = condition13 ? g_sequence_7 : condition12 ? g_sequence_8 : g_sequence_9;
            float3 value25 = condition20 ? g_sequence_0 : condition19 ? g_sequence_1 : condition18 ? g_sequence_2
                : condition17 ? g_sequence_3 : condition16 ? g_sequence_4 : condition15 ? g_sequence_5 : condition14
                ? g_sequence_6 : value24;
            float value26 = condition13 ? g_cursor_7 : condition12 ? g_cursor_8 : g_cursor_9;
            float value27 = condition20 ? g_cursor_0 : condition19 ? g_cursor_1 : condition18 ? g_cursor_2
                : condition17 ? g_cursor_3 : condition16 ? g_cursor_4 : condition15 ? g_cursor_5 : condition14
                ? g_cursor_6 : value26;
            float value28 = value25.z == 1.0 ? min(saturate(1.0 - value27), g_blendTime) : g_blendTime;

            if (value19 != value18 && value23 < value28)
            {
                float sum17 = value21.y - value21.x + 1.0;
                float sum18 = value25.y - value25.x + 1.0;
                float sum19 = value27 + value23 * sum17 / sum18;
                float sum20 = 1.0 - value23 / value28;
                bool condition21 = value21.z == 0.0;
                float sum21 = value23 + 1.0 / sum17;
                float value29 = condition21 ? lerp(value21.x, value21.y, frac(value23))
                    : lerp(value21.x, value21.y, saturate(value23));
                int value30 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value31 = int(value29);
                float4 posTextureSample = g_posTexture.Load(int3(value30, value31, 0));
                int value32 = int(condition21 ? lerp(value21.x, value21.y, frac(sum21))
                    : lerp(value21.x, value21.y, saturate(sum21)));
                float4 posTextureSample1 = g_posTexture.Load(int3(value30, value32, 0));
                float value33 = frac(value29);
                float4 rotTextureSample2 = g_rotTexture.Load(int3(value30, value31, 0));
                uint value34 = asuint(rotTextureSample2.x) >> 30u;
                float sum22 = float(asuint(rotTextureSample2.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum23 = float(asuint(rotTextureSample2.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum24 = float(asuint(rotTextureSample2.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value35 = sqrt(1.0 - sum22 * sum22 - sum23 * sum23 - sum24 * sum24);

                if (value34 != 0u)
                {
                    if (value34 != 1u)
                    {
                        if (value34 != 2u)
                        {
                            float next6 = value35;

                            value35 = sum24;
                            sum24 = next6;
                        }

                        float next7 = sum23;

                        sum23 = value35;
                        value35 = next7;
                    }

                    float next8 = value35;

                    value35 = sum22;
                    sum22 = next8;
                }

                float4 rotTextureSample3 = g_rotTexture.Load(int3(value30, value32, 0));
                uint value36 = asuint(rotTextureSample3.x) >> 30u;
                float sum25 = float(asuint(rotTextureSample3.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum26 = float(asuint(rotTextureSample3.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum27 = float(asuint(rotTextureSample3.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value37 = sqrt(1.0 - sum25 * sum25 - sum26 * sum26 - sum27 * sum27);

                if (value36 != 0u)
                {
                    if (value36 != 1u)
                    {
                        if (value36 != 2u)
                        {
                            float next9 = value37;

                            value37 = sum27;
                            sum27 = next9;
                        }

                        float next10 = sum26;

                        sum26 = value37;
                        value37 = next10;
                    }

                    float next11 = value37;

                    value37 = sum25;
                    sum25 = next11;
                }

                float dotProduct1 = dot(float4(value35, sum22, sum23, sum24), float4(value37, sum25, sum26, sum27));
                float value38 = dotProduct1 >= 0.0 ? 1.0 : -1.0;
                float value39 = min(abs(dotProduct1), 1.0);
                float sum28 = 1.0 - value33;
                bool condition22 = value39 < 1.0;
                float product4 = sqrt(1.0 - value39)
                    * (((0.074261 - value39 * 0.0187293) * value39 - 0.2121144) * value39 + 1.5707288);
                float ratio1 = 1.0 / sqrt(1.0 - value39 * value39);
                float value40 = condition22 ? ratio1 * sin(sum28 * product4) : value33;
                float value41 = condition22 ? ratio1 * sin(value33 * product4) : sum28;
                float sum29 = value40 * value35 + value38 * (value37 * value41);
                float sum30 = value40 * sum22 + value38 * (sum25 * value41);
                float sum31 = value40 * sum23 + value38 * (sum26 * value41);
                float sum32 = value40 * sum24 + value38 * (sum27 * value41);
                bool condition23 = value25.z == 0.0;
                float sum33 = sum19 + 1.0 / sum18;
                float value42 = condition23 ? lerp(value25.x, value25.y, frac(sum19))
                    : lerp(value25.x, value25.y, saturate(sum19));
                int value43 = int(value42);
                int value44 = int(condition23 ? lerp(value25.x, value25.y, frac(sum33))
                    : lerp(value25.x, value25.y, saturate(sum33)));
                float value45 = frac(value42);
                float4 rotTextureSample4 = g_rotTexture.Load(int3(value30, value43, 0));
                uint value46 = asuint(rotTextureSample4.x) >> 30u;
                float sum34 = float(asuint(rotTextureSample4.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum35 = float(asuint(rotTextureSample4.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum36 = float(asuint(rotTextureSample4.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value47 = sqrt(1.0 - sum34 * sum34 - sum35 * sum35 - sum36 * sum36);

                if (value46 != 0u)
                {
                    if (value46 != 1u)
                    {
                        if (value46 != 2u)
                        {
                            float next12 = value47;

                            value47 = sum36;
                            sum36 = next12;
                        }

                        float next13 = sum35;

                        sum35 = value47;
                        value47 = next13;
                    }

                    float next14 = value47;

                    value47 = sum34;
                    sum34 = next14;
                }

                float4 rotTextureSample5 = g_rotTexture.Load(int3(value30, value44, 0));
                uint value48 = asuint(rotTextureSample5.x) >> 30u;
                float sum37 = float(asuint(rotTextureSample5.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum38 = float(asuint(rotTextureSample5.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum39 = float(asuint(rotTextureSample5.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value49 = sqrt(1.0 - sum37 * sum37 - sum38 * sum38 - sum39 * sum39);

                if (value48 != 0u)
                {
                    if (value48 != 1u)
                    {
                        if (value48 != 2u)
                        {
                            float next15 = value49;

                            value49 = sum39;
                            sum39 = next15;
                        }

                        float next16 = sum38;

                        sum38 = value49;
                        value49 = next16;
                    }

                    float next17 = value49;

                    value49 = sum37;
                    sum37 = next17;
                }

                float dotProduct2 = dot(float4(value47, sum34, sum35, sum36), float4(value49, sum37, sum38, sum39));
                float value50 = dotProduct2 >= 0.0 ? 1.0 : -1.0;
                float value51 = min(abs(dotProduct2), 1.0);
                float sum40 = 1.0 - value45;
                bool condition24 = value51 < 1.0;
                float product5 = sqrt(1.0 - value51)
                    * (((0.074261 - value51 * 0.0187293) * value51 - 0.2121144) * value51 + 1.5707288);
                float ratio2 = 1.0 / sqrt(1.0 - value51 * value51);
                float value52 = condition24 ? ratio2 * sin(sum40 * product5) : value45;
                float value53 = condition24 ? ratio2 * sin(value45 * product5) : sum40;
                float sum41 = value52 * value47 + value50 * (value49 * value53);
                float sum42 = value52 * sum34 + value50 * (sum37 * value53);
                float sum43 = value52 * sum35 + value50 * (sum38 * value53);
                float sum44 = value52 * sum36 + value50 * (sum39 * value53);
                float dotProduct3 = dot(float4(sum29, sum30, sum31, sum32), float4(sum41, sum42, sum43, sum44));
                float value54 = dotProduct3 >= 0.0 ? 1.0 : -1.0;
                float value55 = min(abs(dotProduct3), 1.0);
                float sum45 = 1.0 - sum20;
                bool condition25 = value55 < 1.0;
                float product6 = sqrt(1.0 - value55)
                    * (((0.074261 - value55 * 0.0187293) * value55 - 0.2121144) * value55 + 1.5707288);
                float ratio3 = 1.0 / sqrt(1.0 - value55 * value55);
                float value56 = condition25 ? ratio3 * sin(product6 * sum45) : sum20;
                float value57 = condition25 ? ratio3 * sin(product6 * sum20) : sum45;

                value71 = lerp(lerp(posTextureSample.xyz, posTextureSample1.xyz, value33),
                    lerp(g_posTexture.Load(int3(value30, value43, 0)).xyz,
                    g_posTexture.Load(int3(value30, value44, 0)).xyz, value45), sum20);
                value73 = value56 * sum30 + value54 * (sum42 * value57);
                value75 = value56 * sum32 + value54 * (sum44 * value57);
                value72 = value56 * sum29 + value54 * (sum41 * value57);
                value74 = value56 * sum31 + value54 * (sum43 * value57);
            }
            else
            {
                bool condition26 = value21.z == 0.0;
                float sum46 = value23 + 1.0 / (value21.y - value21.x + 1.0);
                float value58 = condition26 ? lerp(value21.x, value21.y, frac(value23))
                    : lerp(value21.x, value21.y, saturate(value23));
                int value59 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value60 = int(value58);
                int value61 = int(condition26 ? lerp(value21.x, value21.y, frac(sum46))
                    : lerp(value21.x, value21.y, saturate(sum46)));
                float value62 = frac(value58);
                float4 rotTextureSample6 = g_rotTexture.Load(int3(value59, value60, 0));
                uint value63 = asuint(rotTextureSample6.x) >> 30u;
                float sum47 = float(asuint(rotTextureSample6.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum48 = float(asuint(rotTextureSample6.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum49 = float(asuint(rotTextureSample6.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value64 = sqrt(1.0 - sum47 * sum47 - sum48 * sum48 - sum49 * sum49);

                if (value63 != 0u)
                {
                    if (value63 != 1u)
                    {
                        if (value63 != 2u)
                        {
                            float next18 = value64;

                            value64 = sum49;
                            sum49 = next18;
                        }

                        float next19 = sum48;

                        sum48 = value64;
                        value64 = next19;
                    }

                    float next20 = value64;

                    value64 = sum47;
                    sum47 = next20;
                }

                float4 rotTextureSample7 = g_rotTexture.Load(int3(value59, value61, 0));
                uint value65 = asuint(rotTextureSample7.x) >> 30u;
                float sum50 = float(asuint(rotTextureSample7.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum51 = float(asuint(rotTextureSample7.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum52 = float(asuint(rotTextureSample7.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value66 = sqrt(1.0 - sum50 * sum50 - sum51 * sum51 - sum52 * sum52);

                if (value65 != 0u)
                {
                    if (value65 != 1u)
                    {
                        if (value65 != 2u)
                        {
                            float next21 = value66;

                            value66 = sum52;
                            sum52 = next21;
                        }

                        float next22 = sum51;

                        sum51 = value66;
                        value66 = next22;
                    }

                    float next23 = value66;

                    value66 = sum50;
                    sum50 = next23;
                }

                float dotProduct4 = dot(float4(value64, sum47, sum48, sum49), float4(value66, sum50, sum51, sum52));
                float value67 = dotProduct4 >= 0.0 ? 1.0 : -1.0;
                float value68 = min(abs(dotProduct4), 1.0);
                float sum53 = 1.0 - value62;
                bool condition27 = value68 < 1.0;
                float product7 = sqrt(1.0 - value68)
                    * (((0.074261 - value68 * 0.0187293) * value68 - 0.2121144) * value68 + 1.5707288);
                float ratio4 = 1.0 / sqrt(1.0 - value68 * value68);
                float value69 = condition27 ? ratio4 * sin(product7 * sum53) : value62;
                float value70 = condition27 ? ratio4 * sin(product7 * value62) : sum53;

                value71 = lerp(g_posTexture.Load(int3(value59, value60, 0)).xyz,
                    g_posTexture.Load(int3(value59, value61, 0)).xyz, value62);
                value73 = value69 * sum47 + value67 * (sum50 * value70);
                value75 = value69 * sum49 + value67 * (sum52 * value70);
                value72 = value69 * value64 + value67 * (value66 * value70);
                value74 = value69 * sum48 + value67 * (sum51 * value70);
            }
        }

        float sum54 = value75 * sum1 + (value74 * sum - sum2 * value72);
        float sum55 = value75 * sum2 + (value72 * sum1 - sum * value73);
        float sum56 = value75 * sum + (value73 * sum2 - sum1 * value74);
        float product8 = value73 * sum56;
        float sum57 = value73 * sum55 - value74 * sum54;
        float sum58 = value74 * sum56 - value72 * sum55;
        float sum59 = value75 * sum4 + (value74 * sum3 - sum5 * value72);
        float sum60 = value75 * sum5 + (value72 * sum4 - sum3 * value73);
        float sum61 = value75 * sum3 + (value73 * sum5 - sum4 * value74);
        float product9 = value73 * sum61;
        float sum62 = value73 * sum60 - value74 * sum59;
        float sum63 = value74 * sum61 - value72 * sum60;
        float sum64 = value75 * product1 + (value74 * product - product2 * value72);
        float sum65 = value75 * product2 + (value72 * product1 - product * value73);
        float sum66 = value75 * product + (value73 * product2 - product1 * value74);
        float product10 = value73 * sum66;
        float sum67 = value73 * sum65 - value74 * sum64;
        float sum68 = value74 * sum66 - value72 * sum65;

        transformed = mul(float4(value71 * 0.01 + input.position0.xyz, 1.0), g_world).xyz;

        float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value76 = max(factor.yw, factor.xz);
        float value77 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value76.y, value76.x)
            * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) : 0.0;
        float3 sum69 = transformed - g_fogParams.m_centerPosition.xyz;
        float dotProduct5 = dot(sum69, sum69);
        float value78 = rsqrt(dotProduct5);
        float product11 = (0.001 < abs(sum69.y) ? sum69.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio5 = (1.0 - exp2(-product11)) * g_fogParamsView.x / product11;
        float blended = lerp(1.0
            - min(exp2(-(max(dotProduct5 * value78 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio5)),
            1.0), 1.0, value77);

        value82 = mul(float4(transformed, 1.0), g_viewProjMat);
        value83 = normalize(mul(normalize(float3(sum57 * 2.0 + sum, sum58 * 2.0 + sum1, (value72 * sum54 - product8)
            * 2.0 + sum2)), (float3x3)g_world));
        value84 = normalize(mul(normalize(float3(sum62 * 2.0 + sum3, sum63 * 2.0 + sum4, (value72 * sum59 - product9)
            * 2.0 + sum5)), (float3x3)g_world));
        value85 = normalize(mul(normalize(float3(sum67 * 2.0 + product, sum68 * 2.0 + product1,
            (value72 * sum64 - product10) * 2.0 + product2)), (float3x3)g_world));
        value86 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
        value87 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    }
    else
    {
        transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;

        float sum70 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum71 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum72 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum73 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
        float sum74 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum75 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum76 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
        float product12 = sum71 * sum75;
        float product13 = sum72 * sum73;
        float sum77 = sum72 * sum75 - sum70 * sum74;
        float4 factor1 = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value79 = max(factor1.yw, factor1.xz);
        float value80 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value79.y, value79.x) : 0.0;
        float3 sum78 = transformed - g_fogParams.m_centerPosition.xyz;
        float dotProduct6 = dot(sum78, sum78);
        float value81 = rsqrt(dotProduct6);
        float product14 = (0.001 < abs(sum78.y) ? sum78.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio6 = (1.0 - exp2(-product14)) * g_fogParamsView.x / product14;
        float blended1 = lerp(1.0
            - min(exp2(-(max(dotProduct6 * value81 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio6)),
            1.0), 1.0, value80);

        value82 = mul(float4(transformed, 1.0), g_viewProjMat);
        value83 = normalize(mul(float3(sum71, sum72, sum70), (float3x3)g_world));
        value84 = normalize(mul(float3(sum73, sum74, sum75), (float3x3)g_world));
        value85 = normalize(mul(float3(sum76 * sum77, sum76 * (sum70 * sum73 - product12), sum76
            * (sum71 * sum74 - product13)), (float3x3)g_world));
        value86 = blended1 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
        value87 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    }

    output.sv_position0 = value82;
    output.normal0 = value83;
    output.tangent0 = value84;
    output.texcoord0 = value85;
    output.texcoord1 = float4(input.texcoord0, 0.0, 0.0);
    output.texcoord2 = transformed;
    output.texcoord3 = float4(value86, value87);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input7 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable)
{
    PS_OUTPUT output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord1.xy);
    float2 sum = (g_useNormalPackDXT1 ? normalMapSample.xy : normalMapSample.wy) * 2.0 - 1.0;
    float3 sum1 = sum.x * input.tangent0 + sum.y * input.texcoord0;
    float dotProduct = dot(sum, sum);
    float3 direction = normalize(sqrt(1.0 - min(dotProduct, 1.0)) * ((input7 ? 1.0 : -1.0) * input.normal0.yzx)
        + sum1.yzx);
    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord1.xy);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord1.xy);
    float2 value1 = g_enableAO ? metallicGlossMapSample.xz : float2(1.0, metallicGlossMapSample.y);
    float3 blended = lerp(diffuseMapSample.xyz, diffuseMapSample.xyz * value1.y
        / (max(max(max(diffuseMapSample.z, diffuseMapSample.y), diffuseMapSample.x), 0.05) + 0.01), value1.y);
    float3 product = saturate(dot(-g_sunLight.m_dir.yzx, direction)) * blended * g_sunLight.m_color.xyz;
    float sum2 = value1.x * (product.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * blended.x)
        * input.texcoord3.w + input.texcoord3.x;
    float sum3 = value1.x * (product.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * blended.y)
        * input.texcoord3.w + input.texcoord3.y;
    float sum4 = value1.x * (product.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * blended.z)
        * input.texcoord3.w + input.texcoord3.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum4 + (sum3 + sum2)) * g_pyrometerParams.xyz
        : float3(sum2, sum3, sum4), 0.0);

    if (DitherTestEnable)
    {
        uint2 value = uint2(input.sv_position0.xy);

        if (g_ditherCoeff * g_ditherMultiplier * 0.01 - g_ditherMap.Load(int3(int2(value & 7u), 0)).x - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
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
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.y);
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.z);
    float dotProduct5, dotProduct6, dotProduct7, value89;
    float3 value85, value86, value87, value88;
    float4 value84;

    if (g_enableVAT)
    {
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
        float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
        float product = sum6 * (sum1 * sum5 - sum2 * sum4);
        float product1 = sum6 * (sum2 * sum3 - sum * sum5);
        float product2 = sum6 * (sum * sum4 - sum1 * sum3);
        bool condition = 0.5 < g_timeRandomizationParams.x;
        float value2 = frac(sin(dot((float(asuint(instancingStreamSample2.w)) * 2.3283064e-10).xxx,
            float3(127.1, 311.7, 783.089))) * 43758.547);
        float sum7 = g_timeRandomizationParams.z - g_timeRandomizationParams.y;
        float sum8 = (condition ? value2 * (sum7 < 0.0 ? sum7 + 1.0 : sum7) * g_AnimationDuration
            + g_timeRandomizationParams.y : 0.0) + g_time.x;
        uint4 rotTextureSize = fxo_size_g_rotTexture_uint(0u);
        float value75, value77, value74, value76;
        float3 value73;

        if (g_timeMode != 3)
        {
            bool condition1 = g_timeMode == 2;
            float value3 = condition1 ? frac(sum8 / g_AnimationDuration) : g_AnimationTime;
            float value4 = float(rotTextureSize.y + 0xffffffffu);
            float2 value5 = float2(rotTextureSize.xy);
            float value6 = g_timeMode != 0 ? value3 : saturate(value3) * value4 / value5.y;
            float sum9 = value6 + 1.0 / (value4 + 1.0);
            float value7 = condition1 ? value4 * frac(value6) : value4 * saturate(value6);
            int value8 = int(value5.x * input.texcoord1.x);
            int value9 = int(value7);
            int value10 = int(condition1 ? value4 * frac(sum9) : value4 * saturate(sum9));
            float value11 = frac(value7);
            float4 rotTextureSample = g_rotTexture.Load(int3(value8, value9, 0));
            uint value12 = asuint(rotTextureSample.x) >> 30u;
            float sum10 = float(asuint(rotTextureSample.x) & 1023u) * 0.0013824176 - 0.7071066;
            float sum11 = float(asuint(rotTextureSample.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
            float sum12 = float(asuint(rotTextureSample.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
            float value13 = sqrt(1.0 - sum10 * sum10 - sum11 * sum11 - sum12 * sum12);

            if (value12 != 0u)
            {
                if (value12 != 1u)
                {
                    if (value12 != 2u)
                    {
                        float next = value13;

                        value13 = sum12;
                        sum12 = next;
                    }

                    float next1 = sum11;

                    sum11 = value13;
                    value13 = next1;
                }

                float next2 = value13;

                value13 = sum10;
                sum10 = next2;
            }

            float4 rotTextureSample1 = g_rotTexture.Load(int3(value8, value10, 0));
            uint value14 = asuint(rotTextureSample1.x) >> 30u;
            float sum13 = float(asuint(rotTextureSample1.x) & 1023u) * 0.0013824176 - 0.7071066;
            float sum14 = float(asuint(rotTextureSample1.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
            float sum15 = float(asuint(rotTextureSample1.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
            float value15 = sqrt(1.0 - sum13 * sum13 - sum14 * sum14 - sum15 * sum15);

            if (value14 != 0u)
            {
                if (value14 != 1u)
                {
                    if (value14 != 2u)
                    {
                        float next3 = value15;

                        value15 = sum15;
                        sum15 = next3;
                    }

                    float next4 = sum14;

                    sum14 = value15;
                    value15 = next4;
                }

                float next5 = value15;

                value15 = sum13;
                sum13 = next5;
            }

            float dotProduct = dot(float4(value13, sum10, sum11, sum12), float4(value15, sum13, sum14, sum15));
            float value16 = dotProduct >= 0.0 ? 1.0 : -1.0;
            float value17 = min(abs(dotProduct), 1.0);
            float sum16 = 1.0 - value11;
            bool condition2 = value17 < 1.0;
            float product3 = sqrt(1.0 - value17)
                * (((0.074261 - value17 * 0.0187293) * value17 - 0.2121144) * value17 + 1.5707288);
            float ratio = 1.0 / sqrt(1.0 - value17 * value17);
            float value18 = condition2 ? ratio * sin(product3 * sum16) : value11;
            float value19 = condition2 ? ratio * sin(product3 * value11) : sum16;

            value73 = lerp(g_posTexture.Load(int3(value8, value9, 0)).xyz,
                g_posTexture.Load(int3(value8, value10, 0)).xyz, value11);
            value75 = value18 * sum10 + value16 * (sum13 * value19);
            value77 = value18 * sum12 + value16 * (sum15 * value19);
            value74 = value18 * value13 + value16 * (value15 * value19);
            value76 = value18 * sum11 + value16 * (sum14 * value19);
        }
        else
        {
            uint value20 = uint(min(max(g_current_sequence, 0.0), 9.0));
            uint value21 = uint(min(max(g_last_sequence, 0.0), 9.0));
            bool condition3 = value20 == 8u;
            bool condition4 = value20 == 7u;
            bool condition5 = value20 == 6u;
            bool condition6 = value20 == 5u;
            bool condition7 = value20 == 4u;
            bool condition8 = value20 == 3u;
            bool condition9 = value20 == 2u;
            bool condition10 = value20 == 1u;
            bool condition11 = value20 == 0u;
            float3 value22 = condition4 ? g_sequence_7 : condition3 ? g_sequence_8 : g_sequence_9;
            float3 value23 = condition11 ? g_sequence_0 : condition10 ? g_sequence_1 : condition9 ? g_sequence_2
                : condition8 ? g_sequence_3 : condition7 ? g_sequence_4 : condition6 ? g_sequence_5 : condition5
                ? g_sequence_6 : value22;
            float value24 = condition4 ? g_cursor_7 : condition3 ? g_cursor_8 : g_cursor_9;
            float value25 = condition11 ? g_cursor_0 : condition10 ? g_cursor_1 : condition9 ? g_cursor_2 : condition8
                ? g_cursor_3 : condition7 ? g_cursor_4 : condition6 ? g_cursor_5 : condition5 ? g_cursor_6 : value24;
            bool condition12 = value21 == 8u;
            bool condition13 = value21 == 7u;
            bool condition14 = value21 == 6u;
            bool condition15 = value21 == 5u;
            bool condition16 = value21 == 4u;
            bool condition17 = value21 == 3u;
            bool condition18 = value21 == 2u;
            bool condition19 = value21 == 1u;
            bool condition20 = value21 == 0u;
            float3 value26 = condition13 ? g_sequence_7 : condition12 ? g_sequence_8 : g_sequence_9;
            float3 value27 = condition20 ? g_sequence_0 : condition19 ? g_sequence_1 : condition18 ? g_sequence_2
                : condition17 ? g_sequence_3 : condition16 ? g_sequence_4 : condition15 ? g_sequence_5 : condition14
                ? g_sequence_6 : value26;
            float value28 = condition13 ? g_cursor_7 : condition12 ? g_cursor_8 : g_cursor_9;
            float value29 = condition20 ? g_cursor_0 : condition19 ? g_cursor_1 : condition18 ? g_cursor_2
                : condition17 ? g_cursor_3 : condition16 ? g_cursor_4 : condition15 ? g_cursor_5 : condition14
                ? g_cursor_6 : value28;
            float value30 = value27.z == 1.0 ? min(saturate(1.0 - value29), g_blendTime) : g_blendTime;

            if (value25 < value30 && value21 != value20)
            {
                float sum17 = value23.y - value23.x + 1.0;
                float sum18 = value27.y - value27.x + 1.0;
                float sum19 = value29 + value25 * sum17 / sum18;
                float sum20 = 1.0 - value25 / value30;
                bool condition21 = value23.z == 0.0;
                float sum21 = value25 + 1.0 / sum17;
                float value31 = condition21 ? lerp(value23.x, value23.y, frac(value25))
                    : lerp(value23.x, value23.y, saturate(value25));
                int value32 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value33 = int(value31);
                float4 posTextureSample = g_posTexture.Load(int3(value32, value33, 0));
                int value34 = int(condition21 ? lerp(value23.x, value23.y, frac(sum21))
                    : lerp(value23.x, value23.y, saturate(sum21)));
                float4 posTextureSample1 = g_posTexture.Load(int3(value32, value34, 0));
                float value35 = frac(value31);
                float4 rotTextureSample2 = g_rotTexture.Load(int3(value32, value33, 0));
                uint value36 = asuint(rotTextureSample2.x) >> 30u;
                float sum22 = float(asuint(rotTextureSample2.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum23 = float(asuint(rotTextureSample2.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum24 = float(asuint(rotTextureSample2.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value37 = sqrt(1.0 - sum22 * sum22 - sum23 * sum23 - sum24 * sum24);

                if (value36 != 0u)
                {
                    if (value36 != 1u)
                    {
                        if (value36 != 2u)
                        {
                            float next6 = value37;

                            value37 = sum24;
                            sum24 = next6;
                        }

                        float next7 = sum23;

                        sum23 = value37;
                        value37 = next7;
                    }

                    float next8 = value37;

                    value37 = sum22;
                    sum22 = next8;
                }

                float4 rotTextureSample3 = g_rotTexture.Load(int3(value32, value34, 0));
                uint value38 = asuint(rotTextureSample3.x) >> 30u;
                float sum25 = float(asuint(rotTextureSample3.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum26 = float(asuint(rotTextureSample3.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum27 = float(asuint(rotTextureSample3.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value39 = sqrt(1.0 - sum25 * sum25 - sum26 * sum26 - sum27 * sum27);

                if (value38 != 0u)
                {
                    if (value38 != 1u)
                    {
                        if (value38 != 2u)
                        {
                            float next9 = value39;

                            value39 = sum27;
                            sum27 = next9;
                        }

                        float next10 = sum26;

                        sum26 = value39;
                        value39 = next10;
                    }

                    float next11 = value39;

                    value39 = sum25;
                    sum25 = next11;
                }

                float dotProduct1 = dot(float4(value37, sum22, sum23, sum24), float4(value39, sum25, sum26, sum27));
                float value40 = dotProduct1 >= 0.0 ? 1.0 : -1.0;
                float value41 = min(abs(dotProduct1), 1.0);
                float sum28 = 1.0 - value35;
                bool condition22 = value41 < 1.0;
                float product4 = sqrt(1.0 - value41)
                    * (((0.074261 - value41 * 0.0187293) * value41 - 0.2121144) * value41 + 1.5707288);
                float ratio1 = 1.0 / sqrt(1.0 - value41 * value41);
                float value42 = condition22 ? ratio1 * sin(product4 * sum28) : value35;
                float value43 = condition22 ? ratio1 * sin(product4 * value35) : sum28;
                float sum29 = value42 * value37 + value40 * (value39 * value43);
                float sum30 = value42 * sum22 + value40 * (sum25 * value43);
                float sum31 = value42 * sum23 + value40 * (sum26 * value43);
                float sum32 = value42 * sum24 + value40 * (sum27 * value43);
                bool condition23 = value27.z == 0.0;
                float sum33 = sum19 + 1.0 / sum18;
                float value44 = condition23 ? lerp(value27.x, value27.y, frac(sum19))
                    : lerp(value27.x, value27.y, saturate(sum19));
                int value45 = int(value44);
                int value46 = int(condition23 ? lerp(value27.x, value27.y, frac(sum33))
                    : lerp(value27.x, value27.y, saturate(sum33)));
                float value47 = frac(value44);
                float4 rotTextureSample4 = g_rotTexture.Load(int3(value32, value45, 0));
                uint value48 = asuint(rotTextureSample4.x) >> 30u;
                float sum34 = float(asuint(rotTextureSample4.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum35 = float(asuint(rotTextureSample4.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum36 = float(asuint(rotTextureSample4.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value49 = sqrt(1.0 - sum34 * sum34 - sum35 * sum35 - sum36 * sum36);

                if (value48 != 0u)
                {
                    if (value48 != 1u)
                    {
                        if (value48 != 2u)
                        {
                            float next12 = value49;

                            value49 = sum36;
                            sum36 = next12;
                        }

                        float next13 = sum35;

                        sum35 = value49;
                        value49 = next13;
                    }

                    float next14 = value49;

                    value49 = sum34;
                    sum34 = next14;
                }

                float4 rotTextureSample5 = g_rotTexture.Load(int3(value32, value46, 0));
                uint value50 = asuint(rotTextureSample5.x) >> 30u;
                float sum37 = float(asuint(rotTextureSample5.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum38 = float(asuint(rotTextureSample5.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum39 = float(asuint(rotTextureSample5.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value51 = sqrt(1.0 - sum37 * sum37 - sum38 * sum38 - sum39 * sum39);

                if (value50 != 0u)
                {
                    if (value50 != 1u)
                    {
                        if (value50 != 2u)
                        {
                            float next15 = value51;

                            value51 = sum39;
                            sum39 = next15;
                        }

                        float next16 = sum38;

                        sum38 = value51;
                        value51 = next16;
                    }

                    float next17 = value51;

                    value51 = sum37;
                    sum37 = next17;
                }

                float dotProduct2 = dot(float4(value49, sum34, sum35, sum36), float4(value51, sum37, sum38, sum39));
                float value52 = dotProduct2 >= 0.0 ? 1.0 : -1.0;
                float value53 = min(abs(dotProduct2), 1.0);
                float sum40 = 1.0 - value47;
                bool condition24 = value53 < 1.0;
                float product5 = sqrt(1.0 - value53)
                    * (((0.074261 - value53 * 0.0187293) * value53 - 0.2121144) * value53 + 1.5707288);
                float ratio2 = 1.0 / sqrt(1.0 - value53 * value53);
                float value54 = condition24 ? ratio2 * sin(product5 * sum40) : value47;
                float value55 = condition24 ? ratio2 * sin(product5 * value47) : sum40;
                float sum41 = value54 * value49 + value52 * (value51 * value55);
                float sum42 = value54 * sum34 + value52 * (sum37 * value55);
                float sum43 = value54 * sum35 + value52 * (sum38 * value55);
                float sum44 = value54 * sum36 + value52 * (sum39 * value55);
                float dotProduct3 = dot(float4(sum29, sum30, sum31, sum32), float4(sum41, sum42, sum43, sum44));
                float value56 = dotProduct3 >= 0.0 ? 1.0 : -1.0;
                float value57 = min(abs(dotProduct3), 1.0);
                float sum45 = 1.0 - sum20;
                bool condition25 = value57 < 1.0;
                float product6 = sqrt(1.0 - value57)
                    * (((0.074261 - value57 * 0.0187293) * value57 - 0.2121144) * value57 + 1.5707288);
                float ratio3 = 1.0 / sqrt(1.0 - value57 * value57);
                float value58 = condition25 ? ratio3 * sin(product6 * sum45) : sum20;
                float value59 = condition25 ? ratio3 * sin(product6 * sum20) : sum45;

                value73 = lerp(lerp(posTextureSample.xyz, posTextureSample1.xyz, value35),
                    lerp(g_posTexture.Load(int3(value32, value45, 0)).xyz,
                    g_posTexture.Load(int3(value32, value46, 0)).xyz, value47), sum20);
                value75 = value58 * sum30 + value56 * (sum42 * value59);
                value76 = value58 * sum31 + value56 * (sum43 * value59);
                value74 = value58 * sum29 + value56 * (sum41 * value59);
                value77 = value58 * sum32 + value56 * (sum44 * value59);
            }
            else
            {
                bool condition26 = value23.z == 0.0;
                float sum46 = value25 + 1.0 / (value23.y - value23.x + 1.0);
                float value60 = condition26 ? lerp(value23.x, value23.y, frac(value25))
                    : lerp(value23.x, value23.y, saturate(value25));
                int value61 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value62 = int(value60);
                int value63 = int(condition26 ? lerp(value23.x, value23.y, frac(sum46))
                    : lerp(value23.x, value23.y, saturate(sum46)));
                float value64 = frac(value60);
                float4 rotTextureSample6 = g_rotTexture.Load(int3(value61, value62, 0));
                uint value65 = asuint(rotTextureSample6.x) >> 30u;
                float sum47 = float(asuint(rotTextureSample6.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum48 = float(asuint(rotTextureSample6.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum49 = float(asuint(rotTextureSample6.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value66 = sqrt(1.0 - sum47 * sum47 - sum48 * sum48 - sum49 * sum49);

                if (value65 != 0u)
                {
                    if (value65 != 1u)
                    {
                        if (value65 != 2u)
                        {
                            float next18 = value66;

                            value66 = sum49;
                            sum49 = next18;
                        }

                        float next19 = sum48;

                        sum48 = value66;
                        value66 = next19;
                    }

                    float next20 = value66;

                    value66 = sum47;
                    sum47 = next20;
                }

                float4 rotTextureSample7 = g_rotTexture.Load(int3(value61, value63, 0));
                uint value67 = asuint(rotTextureSample7.x) >> 30u;
                float sum50 = float(asuint(rotTextureSample7.x) & 1023u) * 0.0013824176 - 0.7071066;
                float sum51 = float(asuint(rotTextureSample7.x) >> 10u & 1023u) * 0.0013824176 - 0.7071066;
                float sum52 = float(asuint(rotTextureSample7.x) >> 20u & 1023u) * 0.0013824176 - 0.7071066;
                float value68 = sqrt(1.0 - sum50 * sum50 - sum51 * sum51 - sum52 * sum52);

                if (value67 != 0u)
                {
                    if (value67 != 1u)
                    {
                        if (value67 != 2u)
                        {
                            float next21 = value68;

                            value68 = sum52;
                            sum52 = next21;
                        }

                        float next22 = sum51;

                        sum51 = value68;
                        value68 = next22;
                    }

                    float next23 = value68;

                    value68 = sum50;
                    sum50 = next23;
                }

                float dotProduct4 = dot(float4(value66, sum47, sum48, sum49), float4(value68, sum50, sum51, sum52));
                float value69 = dotProduct4 >= 0.0 ? 1.0 : -1.0;
                float value70 = min(abs(dotProduct4), 1.0);
                float sum53 = 1.0 - value64;
                bool condition27 = value70 < 1.0;
                float product7 = sqrt(1.0 - value70)
                    * (((0.074261 - value70 * 0.0187293) * value70 - 0.2121144) * value70 + 1.5707288);
                float ratio4 = 1.0 / sqrt(1.0 - value70 * value70);
                float value71 = condition27 ? ratio4 * sin(product7 * sum53) : value64;
                float value72 = condition27 ? ratio4 * sin(product7 * value64) : sum53;

                value73 = lerp(g_posTexture.Load(int3(value61, value62, 0)).xyz,
                    g_posTexture.Load(int3(value61, value63, 0)).xyz, value64);
                value75 = value71 * sum47 + value69 * (sum50 * value72);
                value76 = value71 * sum48 + value69 * (sum51 * value72);
                value74 = value71 * value66 + value69 * (value68 * value72);
                value77 = value71 * sum49 + value69 * (sum52 * value72);
            }
        }

        float3 sum54 = value73 * 0.01 + input.position0.xyz;
        float sum55 = value77 * sum1 + (value76 * sum - sum2 * value74);
        float sum56 = value77 * sum2 + (value74 * sum1 - sum * value75);
        float sum57 = value77 * sum + (value75 * sum2 - sum1 * value76);
        float product8 = value76 * sum55;
        float product9 = value74 * sum56;
        float product10 = value75 * sum57;
        float3 direction = normalize(float3((value75 * sum56 - product8) * 2.0 + sum, (value76 * sum57 - product9)
            * 2.0 + sum1, (value74 * sum55 - product10) * 2.0 + sum2));
        float sum58 = value77 * sum4 + (value76 * sum3 - sum5 * value74);
        float sum59 = value77 * sum5 + (value74 * sum4 - sum3 * value75);
        float sum60 = value77 * sum3 + (value75 * sum5 - sum4 * value76);
        float product11 = value76 * sum58;
        float product12 = value74 * sum59;
        float product13 = value75 * sum60;
        float3 direction1 = normalize(float3((value75 * sum59 - product11) * 2.0 + sum3, (value76 * sum60 - product12)
            * 2.0 + sum4, (value74 * sum58 - product13) * 2.0 + sum5));
        float sum61 = value77 * product1 + (value76 * product - product2 * value74);
        float sum62 = value77 * product2 + (value74 * product1 - product * value75);
        float sum63 = value77 * product + (value75 * product2 - product1 * value76);
        float product14 = value76 * sum61;
        float product15 = value74 * sum62;
        float product16 = value75 * sum63;
        float3 direction2 = normalize(float3((value75 * sum62 - product14) * 2.0 + product,
            (value76 * sum63 - product15) * 2.0 + product1, (value74 * sum61 - product16) * 2.0 + product2));

        dotProduct5 = dot(float4(sum54, 1.0),
            float4(instancingStreamSample.x, instancingStreamSample1.x, instancingStreamSample2.x,
            instancingStreamSample3.x));
        dotProduct6 = dot(float4(sum54, 1.0),
            float4(instancingStreamSample.y, instancingStreamSample1.y, instancingStreamSample2.y,
            instancingStreamSample3.y));
        dotProduct7 = dot(float4(sum54, 1.0),
            float4(instancingStreamSample.z, instancingStreamSample1.z, instancingStreamSample2.z,
            instancingStreamSample3.z));

        float2 value78 = max(saturate((dotProduct7 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
            saturate((dotProduct5 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
        float value79 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value78.y, value78.x)
            * saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct6 * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) : 0.0;
        float sum64 = dotProduct5 - g_fogParams.m_centerPosition.x;
        float sum65 = dotProduct6 - g_fogParams.m_centerPosition.y;
        float sum66 = dotProduct7 - g_fogParams.m_centerPosition.z;
        float dotProduct8 = dot(float3(sum64, sum65, sum66), float3(sum64, sum65, sum66));
        float value80 = rsqrt(dotProduct8);
        float product17 = (0.001 < abs(sum65) ? sum65 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio5 = (1.0 - exp2(-product17)) * g_fogParamsView.x / product17;
        float blended = lerp(1.0
            - min(exp2(-(max(dotProduct8 * value80 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio5)),
            1.0), 1.0, value79);

        value84 = mul(float4(float3(dotProduct5, dotProduct6, dotProduct7), 1.0), g_viewProjMat);
        value85 = normalize(direction.z * instancingStreamSample2.xyz
            + (direction.x * instancingStreamSample.xyz + instancingStreamSample1.xyz * direction.y));
        value86 = normalize(direction1.z * instancingStreamSample2.xyz
            + (direction1.x * instancingStreamSample.xyz + instancingStreamSample1.xyz * direction1.y));
        value87 = normalize(direction2.z * instancingStreamSample2.xyz
            + (direction2.x * instancingStreamSample.xyz + instancingStreamSample1.xyz * direction2.y));
        value88 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
        value89 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    }
    else
    {
        dotProduct5 = dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample.x, instancingStreamSample1.x, instancingStreamSample2.x,
            instancingStreamSample3.x));
        dotProduct6 = dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample.y, instancingStreamSample1.y, instancingStreamSample2.y,
            instancingStreamSample3.y));
        dotProduct7 = dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample.z, instancingStreamSample1.z, instancingStreamSample2.z,
            instancingStreamSample3.z));

        float sum67 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum68 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum69 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum70 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
        float sum71 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum72 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum73 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
        float sum74 = sum69 * sum72 - sum67 * sum71;
        float sum75 = sum67 * sum70 - sum68 * sum72;
        float sum76 = sum68 * sum71 - sum69 * sum70;
        float2 value81 = max(saturate((dotProduct7 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
            saturate((dotProduct5 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
        float value82 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct6 * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value81.y, value81.x) : 0.0;
        float sum77 = dotProduct5 - g_fogParams.m_centerPosition.x;
        float sum78 = dotProduct6 - g_fogParams.m_centerPosition.y;
        float sum79 = dotProduct7 - g_fogParams.m_centerPosition.z;
        float dotProduct9 = dot(float3(sum77, sum78, sum79), float3(sum77, sum78, sum79));
        float value83 = rsqrt(dotProduct9);
        float product18 = (0.001 < abs(sum78) ? sum78 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio6 = (1.0 - exp2(-product18)) * g_fogParamsView.x / product18;
        float blended1 = lerp(1.0
            - min(exp2(-(max(dotProduct9 * value83 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio6)),
            1.0), 1.0, value82);

        value84 = mul(float4(float3(dotProduct5, dotProduct6, dotProduct7), 1.0), g_viewProjMat);
        value85 = normalize(sum67 * instancingStreamSample2.xyz
            + (sum68 * instancingStreamSample.xyz + instancingStreamSample1.xyz * sum69));
        value86 = normalize(sum72 * instancingStreamSample2.xyz
            + (sum70 * instancingStreamSample.xyz + instancingStreamSample1.xyz * sum71));
        value87 = normalize(sum73 * sum76 * instancingStreamSample2.xyz
            + (sum73 * sum74 * instancingStreamSample.xyz + instancingStreamSample1.xyz * (sum73 * sum75)));
        value88 = blended1 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
        value89 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    }

    output.sv_position0 = value84;
    output.normal0 = value85;
    output.tangent0 = value86;
    output.texcoord0 = value87;
    output.texcoord1 = float4(input.texcoord0, 0.0, 0.0);
    output.texcoord2 = float3(dotProduct5, dotProduct6, dotProduct7);
    output.texcoord3 = float4(value88, value89);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float3 value29;

    if (g_enableVAT)
    {
        uint4 rotTextureSize = fxo_size_g_rotTexture_uint(0u);
        float3 value28;

        if (g_timeMode != 3)
        {
            bool condition = g_timeMode == 2;
            float value = condition ? frac(g_time.x / g_AnimationDuration) : g_AnimationTime;
            float value1 = float(rotTextureSize.y + 0xffffffffu);
            float2 value2 = float2(rotTextureSize.xy);
            float value3 = g_timeMode != 0 ? value : value1 * saturate(value) / value2.y;
            float sum = 1.0 / (value1 + 1.0) + value3;
            float value4 = condition ? value1 * frac(value3) : value1 * saturate(value3);
            float value5 = condition ? value1 * frac(sum) : value1 * saturate(sum);
            int value6 = int(value2.x * input.texcoord1.x);
            int value7 = int(value4);

            value28 = lerp(g_posTexture.Load(int3(value6, value7, 0)).xyz,
                g_posTexture.Load(int3(value6, int(value5), 0)).xyz, frac(value4));
        }
        else
        {
            uint value8 = uint(min(max(g_current_sequence, 0.0), 9.0));
            uint value9 = uint(min(max(g_last_sequence, 0.0), 9.0));
            bool condition1 = value8 == 8u;
            bool condition2 = value8 == 7u;
            bool condition3 = value8 == 6u;
            bool condition4 = value8 == 5u;
            bool condition5 = value8 == 4u;
            bool condition6 = value8 == 3u;
            bool condition7 = value8 == 2u;
            bool condition8 = value8 == 1u;
            bool condition9 = value8 == 0u;
            float3 value10 = condition2 ? g_sequence_7 : condition1 ? g_sequence_8 : g_sequence_9;
            float3 value11 = condition9 ? g_sequence_0 : condition8 ? g_sequence_1 : condition7 ? g_sequence_2
                : condition6 ? g_sequence_3 : condition5 ? g_sequence_4 : condition4 ? g_sequence_5 : condition3
                ? g_sequence_6 : value10;
            float value12 = condition2 ? g_cursor_7 : condition1 ? g_cursor_8 : g_cursor_9;
            float value13 = condition9 ? g_cursor_0 : condition8 ? g_cursor_1 : condition7 ? g_cursor_2 : condition6
                ? g_cursor_3 : condition5 ? g_cursor_4 : condition4 ? g_cursor_5 : condition3 ? g_cursor_6 : value12;
            bool condition10 = value9 == 8u;
            bool condition11 = value9 == 7u;
            bool condition12 = value9 == 6u;
            bool condition13 = value9 == 5u;
            bool condition14 = value9 == 4u;
            bool condition15 = value9 == 3u;
            bool condition16 = value9 == 2u;
            bool condition17 = value9 == 1u;
            bool condition18 = value9 == 0u;
            float3 value14 = condition11 ? g_sequence_7 : condition10 ? g_sequence_8 : g_sequence_9;
            float3 value15 = condition18 ? g_sequence_0 : condition17 ? g_sequence_1 : condition16 ? g_sequence_2
                : condition15 ? g_sequence_3 : condition14 ? g_sequence_4 : condition13 ? g_sequence_5 : condition12
                ? g_sequence_6 : value14;
            float value16 = condition11 ? g_cursor_7 : condition10 ? g_cursor_8 : g_cursor_9;
            float value17 = condition18 ? g_cursor_0 : condition17 ? g_cursor_1 : condition16 ? g_cursor_2
                : condition15 ? g_cursor_3 : condition14 ? g_cursor_4 : condition13 ? g_cursor_5 : condition12
                ? g_cursor_6 : value16;
            float value18 = value15.z == 1.0 ? min(saturate(1.0 - value17), g_blendTime) : g_blendTime;

            if (value9 != value8 && value13 < value18)
            {
                float sum1 = value11.y - value11.x + 1.0;
                float sum2 = value15.y - value15.x + 1.0;
                float sum3 = value17 + sum1 * value13 / sum2;
                float sum4 = 1.0 - value13 / value18;
                bool condition19 = value11.z == 0.0;
                float sum5 = 1.0 / sum1 + value13;
                float value19 = condition19 ? lerp(value11.x, value11.y, frac(value13))
                    : lerp(value11.x, value11.y, saturate(value13));
                float value20 = condition19 ? lerp(value11.x, value11.y, frac(sum5))
                    : lerp(value11.x, value11.y, saturate(sum5));
                int value21 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value22 = int(value19);
                float3 blended = lerp(g_posTexture.Load(int3(value21, value22, 0)).xyz,
                    g_posTexture.Load(int3(value21, int(value20), 0)).xyz, frac(value19));
                bool condition20 = value15.z == 0.0;
                float sum6 = 1.0 / sum2 + sum3;
                float blended1 = lerp(value15.x, value15.y, frac(sum6));
                float blended2 = lerp(value15.x, value15.y, saturate(sum6));
                float value23 = condition20 ? lerp(value15.x, value15.y, frac(sum3))
                    : lerp(value15.x, value15.y, saturate(sum3));
                float4 posTextureSample = g_posTexture.Load(int3(value21, int(value23), 0));

                value28 = lerp(blended, lerp(posTextureSample.xyz,
                    g_posTexture.Load(int3(value21, int(condition20 ? blended1 : blended2), 0)).xyz, frac(value23)),
                    sum4);
            }
            else
            {
                bool condition21 = value11.z == 0.0;
                float sum7 = 1.0 / (value11.y - value11.x + 1.0) + value13;
                float value24 = condition21 ? lerp(value11.x, value11.y, frac(value13))
                    : lerp(value11.x, value11.y, saturate(value13));
                float value25 = condition21 ? lerp(value11.x, value11.y, frac(sum7))
                    : lerp(value11.x, value11.y, saturate(sum7));
                int value26 = int(float(rotTextureSize.x) * input.texcoord1.x);
                int value27 = int(value24);

                value28 = lerp(g_posTexture.Load(int3(value26, value27, 0)).xyz,
                    g_posTexture.Load(int3(value26, int(value25), 0)).xyz, frac(value24));
            }
        }

        value29 = value28 * 0.01 + input.position0.xyz;
    }
    else
    {
        value29 = input.position0.xyz;
    }

    output.sv_position0 = mul(float4(mul(float4(value29, 1.0), g_world).xyz, 1.0), g_viewProjMat);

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

