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
float4 uTransform_diffuse < bool exposed = true; string name = "U Transform"; string desc = "The U-transform vector for the material"; string groupName = "Material Settings.Shading"; float4 range = {-100, 100, 0.01, 2}; > = float4(1.0, 0.0, 0.0, 0.0);
float4 vTransform_diffuse < bool exposed = true; string name = "V Transform"; string desc = "The V-transform vector for the material"; string groupName = "Material Settings.Shading"; float4 range = {-100, 100, 0.01, 2}; > = float4(0.0, 1.0, 0.0, 0.0);
float4 uTransform < bool exposed = true; string name = "U Transform"; string desc = "The U-transform vector for the diffuse material"; string groupName = "Material Settings.Shading"; float4 range = {-100, 100, 0.01, 2}; > = float4(1.0, 0.0, 0.0, 0.0);
float4 vTransform < bool exposed = true; string name = "V Transform"; string desc = "The V-transform vector for the diffuse material"; string groupName = "Material Settings.Shading"; float4 range = {-100, 100, 0.01, 2}; > = float4(0.0, 1.0, 0.0, 0.0);
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
int textureOperation < bool exposed = true; string name = "Texture Operation"; string desc = "D3D Texture Stage operation to use for blending the layer"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('DISABLE',                   1);('SELECTARG1',                2);('SELECTARG2',                3);('MODULATE',                  4);('MODULATE2X',                5);('MODULATE4X',                6);('ADD',                       7);('ADDSIGNED',                 8);('ADDSIGNED2X',               9);('SUBTRACT',                  10);('ADDSMOOTH',                 11);('BLENDDIFFUSEALPHA',         12);('BLENDTEXTUREALPHA',         13);('BLENDFACTORALPHA',          14);('BLENDTEXTUREALPHAPM',       15);('BLENDCURRENTALPHA',         16);('PREMODULATE',               17);('MODULATEALPHA_ADDCOLOR',    18);('MODULATECOLOR_ADDALPHA',    19);('MODULATEINVALPHA_ADDCOLOR', 20);('MODULATEINVCOLOR_ADDALPHA', 21);('BUMPENVMAP',                22);('BUMPENVMAPLUMINANCE',       23);('DOTPRODUCT3',               24);('MULTIPLYADD',               25);('LERP',                      26);"; > = 18;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3, 4];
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
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool g_defaultPBSConversionParams < bool exposed = true; string name = "Use Default PBS Parameters"; string groupName = "Material Settings.Conversion Params"; string desc = "Check if the default params were changed"; > = true : [true, false];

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
Texture2D otherMap < bool exposed = true; string name = "Other Map"; string desc = "The other map for the material, to which the uv transform will be applied."; string groupName = "Texture Maps"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;

sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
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

sampler otherSampler = sampler_state
{
    Texture = otherMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord7 : TEXCOORD7;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float product = g_time.x * uTransform_diffuse.z;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = float4(dot(float4(input.texcoord0, 1.0, 1.0),
        float4(uTransform_diffuse.xy, product, uTransform_diffuse.w)),
        dot(float4(input.texcoord0, 1.0, 1.0),
        float4(vTransform_diffuse.xy, g_time.x * vTransform_diffuse.z, vTransform_diffuse.w)),
        dot(float4(input.texcoord0, 1.0, 1.0), float4(uTransform.xy, g_time.x * uTransform.z, uTransform.w)),
        dot(float4(input.texcoord0, 1.0, 1.0), float4(vTransform.xy, g_time.x * vTransform.z, vTransform.w)));
    output.texcoord1 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord2 = float4(g_writeGBufferVelocityBranch
        ? mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw : 0.0, 0.0);
    output.texcoord7 = input.color0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool DefaultPBSConversionParams,
    uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord0.zw);
    float4 otherMapSample = tex2D(otherSampler, input.texcoord0.zw);
    float3 value;

    if (textureOperation == 18)
    {
        value = diffuseMapSample.w * otherMapSample.xyz + diffuseMapSample.xyz;
    }
    else if (textureOperation == 7)
    {
        value = diffuseMapSample.xyz + otherMapSample.xyz;
    }
    else if (textureOperation == 4)
    {
        value = diffuseMapSample.xyz * otherMapSample.xyz;
    }
    else
    {
        float3 sum = (1.0 - diffuseMapSample.w) * otherMapSample.xyz + diffuseMapSample.xyz;
        bool4 condition = textureOperation == int4(20, 2, 3, 5);
        float3 product = diffuseMapSample.xyz * otherMapSample.xyz;
        float3 sum1 = product * 2.0;
        bool condition1 = textureOperation == 6;

        value = condition.x ? sum : condition.y ? diffuseMapSample.xyz : condition.z ? otherMapSample.xyz : condition.w
            ? sum1 : condition1 ? product * 4.0 : diffuseMapSample.xyz + otherMapSample.xyz;
    }

    float2 value1 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);

    output.sv_target0.zw = float2(0.0, (applyOverlay ? value1.y : value1.x) * 0.003921569);
    output.sv_target1 = float4(input.texcoord1 * 0.5 + 0.5, 0.0);

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord2.xy / input.texcoord2.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }

    output.sv_target3.zw = 0.0;

    if (AlphaTestEnable)
    {
        if (diffuseMapSample.w - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float power, sum3;
    float3 sum2;

    if (!DefaultPBSConversionParams)
    {
        sum2 = g_albedoConversions.y * pow(value, g_albedoConversions.z) + g_albedoConversions.x;
        power = pow(g_glossConversions.x, 0.625);
        sum3 = value.y + value.x;
    }
    else
    {
        if (0.0 < g_albedoParams.baseColor.w)
        {
            float3 sum4 = value - 0.5;

            value = lerp(g_albedoParams.baseColor.xyz,
                lerp(g_albedoParams.params.y * sum4 + 0.5, value, min(abs(sum4 * 2.0), 1.0)), g_albedoParams.params.x);
        }

        output.sv_target0.xy = float2(0.04, 0.0);
    }

    if (!DefaultPBSConversionParams)
    {
        output.sv_target0.xy = float2(pow(saturate((value.z + sum3) * g_metallicConversions.w), g_glossConversions.w)
            * pow(saturate(g_metallicConversions.x), 0.45), power);
        output.sv_target2 = float4(max(lerp(sum2, dot(sum2, float3(0.2125, 0.7154, 0.0721)), -g_albedoConversions.w),
            0.0), 0.007843138);
    }
    else
    {
        output.sv_target2 = float4(value, 0.003921569);
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x;
    int value1 = value + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value1);
    int3 value2 = value1 + int3(1, 2, 3);
    float4 instancingStreamSample1 = g_instancingStream.Load(value2.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value2.y);
    float4 instancingStreamSample3 = g_instancingStream.Load(value2.z);
    float product = g_time.x * uTransform_diffuse.z;
    float value3 = float(input.normal0 >> 8u & 255u);
    float value4 = float(input.normal0 >> 16u & 255u);
    float value5 = float(input.normal0 & 255u);
    int value6 = value + ((g_instancingParams.z << 2) + g_instancingParams.y);
    float4 instancingStreamSample4 = g_instancingStream.Load(value6);
    int3 value7 = value6 + int3(1, 2, 3);
    float4 instancingStreamSample5 = g_instancingStream.Load(value7.x);
    float4 instancingStreamSample6 = g_instancingStream.Load(value7.y);
    float4 instancingStreamSample7 = g_instancingStream.Load(value7.z);

    output.sv_position0 = mul(float4(float3(dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.x, instancingStreamSample1.x, instancingStreamSample2.x,
        instancingStreamSample3.x)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.y, instancingStreamSample1.y, instancingStreamSample2.y,
        instancingStreamSample3.y)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.z, instancingStreamSample1.z, instancingStreamSample2.z,
        instancingStreamSample3.z))), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = float4(dot(float4(input.texcoord0, 1.0, 1.0),
        float4(uTransform_diffuse.xy, product, uTransform_diffuse.w)),
        dot(float4(input.texcoord0, 1.0, 1.0),
        float4(vTransform_diffuse.xy, g_time.x * vTransform_diffuse.z, vTransform_diffuse.w)),
        dot(float4(input.texcoord0, 1.0, 1.0), float4(uTransform.xy, g_time.x * uTransform.z, uTransform.w)),
        dot(float4(input.texcoord0, 1.0, 1.0), float4(vTransform.xy, g_time.x * vTransform.z, vTransform.w)));
    output.texcoord1 = normalize((value4 * 0.007874016 - 1.0) * instancingStreamSample2.xyz
        + ((value5 * 0.007874016 - 1.0) * instancingStreamSample.xyz + instancingStreamSample1.xyz
        * (value3 * 0.007874016 - 1.0)));
    output.texcoord2 = float4(g_writeGBufferVelocityBranch
        ? mul(float4(float3(dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample4.x, instancingStreamSample5.x, instancingStreamSample6.x,
        instancingStreamSample7.x)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample4.y, instancingStreamSample5.y, instancingStreamSample6.y,
        instancingStreamSample7.y)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample4.z, instancingStreamSample5.z, instancingStreamSample6.z,
        instancingStreamSample7.z))), 1.0), g_reprojectionMat).xyw : 0.0, instancingStreamSample3.w == 0.5 ? 1.0 : 0.0);
    output.texcoord7 = input.color0;

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_viewProjMat);
    float product = g_time.x * uTransform_diffuse.z;

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = g_shadowAlgoParams.x * transformed1.w + transformed1.z;
    }
    else
    {
        output.sv_position0.z = transformed1.z;
    }

    output.sv_position0.xyw = transformed1.xyw;
    output.texcoord0 = float4(dot(float4(input.texcoord0, 1.0, 1.0),
        float4(uTransform_diffuse.xy, product, uTransform_diffuse.w)),
        dot(float4(input.texcoord0, 1.0, 1.0),
        float4(vTransform_diffuse.xy, g_time.x * vTransform_diffuse.z, vTransform_diffuse.w)),
        dot(float4(input.texcoord0, 1.0, 1.0), float4(uTransform.xy, g_time.x * uTransform.z, uTransform.w)),
        dot(float4(input.texcoord0, 1.0, 1.0), float4(vTransform.xy, g_time.x * vTransform.z, vTransform.w)));

    if (ShadowAlgo != 4)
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

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT_1 output;

    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else if (ShadowAlgo == 2)
    {
        output.sv_target0 = 1.0;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }

    if (AlphaTestEnable)
    {
        if (tex2D(diffuseSampler, input.texcoord0.xy).w - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (ShadowAlgo == 4)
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

    return output;
}

VS_OUTPUT_1 fxo_entry5(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.y);
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.z);
    float dotProduct = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.y, instancingStreamSample1.y, instancingStreamSample2.y,
        instancingStreamSample3.y));
    float dotProduct1 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.z, instancingStreamSample1.z, instancingStreamSample2.z,
        instancingStreamSample3.z));
    float dotProduct2 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.x, instancingStreamSample1.x, instancingStreamSample2.x,
        instancingStreamSample3.x));
    float4 transformed = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_viewProjMat);
    float product = g_time.x * uTransform_diffuse.z;

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = g_shadowAlgoParams.x * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = float4(dot(float4(input.texcoord0, 1.0, 1.0),
        float4(uTransform_diffuse.xy, product, uTransform_diffuse.w)),
        dot(float4(input.texcoord0, 1.0, 1.0),
        float4(vTransform_diffuse.xy, g_time.x * vTransform_diffuse.z, vTransform_diffuse.w)),
        dot(float4(input.texcoord0, 1.0, 1.0), float4(uTransform.xy, g_time.x * uTransform.z, uTransform.w)),
        dot(float4(input.texcoord0, 1.0, 1.0), float4(vTransform.xy, g_time.x * vTransform.z, vTransform.w)));

    if (ShadowAlgo != 4)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_defaultPBSConversionParams, g_writeGBufferVelocity);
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_defaultPBSConversionParams, g_writeGBufferVelocity);
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            SlopeScaledDepthBias = (g_useSlopeScaledDepthBias) ? 1.0 : 0.0;
            DepthFunc = LEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry3(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_shadowAlgo);
    }
}

technique ShadowInstanced < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
            SlopeScaledDepthBias = (g_useSlopeScaledDepthBias) ? 1.0 : 0.0;
            DepthFunc = LEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry5(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_shadowAlgo);
    }
}

