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
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
float4x4 worldSticker;
bool g_isTank;
float alpha;
float4 g_wHitNormal;
float g_fadeEnable;
float g_emissionAnimationSpeed;
float g_emissionHDRBrightness;
float g_emissionLDRBrightness;
float4 g_letter0;
float4 g_letter1;
float4 g_letter2;
float4 g_letter3;
float4 g_letter4;
float4 g_lettersBounds12;
float4 g_lettersBounds34;
float4 g_lettersBounds5;
float3 g_lettersYBounds;
float2 g_shadedLettersBounds;
float4 g_stickerColor;
float2 g_stickerLuminance;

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
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_isMirrored = false : [true, false];
selection bool g_isParallaxEnabled = true : [true, false];
selection bool g_tankClanEmblem = false : [true, false];
selection int g_lettersCount = 0 : [0, 1, 2, 3, 4, 5];
selection bool g_maskEnabled = false : [true, false];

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
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D g_albedoMap;
Texture2D g_normalMap;
Texture2D g_gmMap;
Texture2D g_emissionMap;
Texture2D g_emissionPattern;
Texture2D g_fontMap;
Texture2D g_fontMask;

SamplerState DecalSamplerState_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
sampler DecalSamplerStateSampler = sampler_state
{
    Texture = g_albedoMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_emissionMapSampler = sampler_state
{
    Texture = g_emissionMap;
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

sampler g_emissionPatternSampler = sampler_state
{
    Texture = g_emissionPattern;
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

sampler g_fontMapSmlSampler = sampler_state
{
    Texture = g_fontMap;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_fontMaskSmlSampler = sampler_state
{
    Texture = g_fontMask;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_gmMapSmlSampler = sampler_state
{
    Texture = g_gmMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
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
    float3 texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool IsMirrored)
{
    VS_OUTPUT output;
    float4 sum = input.position0.w * worldSticker[3] + mul(input.position0.xyz, (float3x4)worldSticker);
    float3 sum1 = g_cameraPos.xyz - sum.xyz;
    float3 sum2 = min(dot(sum1, sum1), 144.0) * 0.00034722223 * normalize(sum1) + sum.xyz;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float4 factor = saturate((sum2.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value2 = max(factor.yw, factor.xz);
    float value3 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value2.y, value2.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum2.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float3 sum3 = sum2 - g_fogParams.m_centerPosition.xyz;
    float dotProduct = dot(sum3, sum3);
    float product = (0.001 < abs(sum3.y) ? sum3.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value4 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value4 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value3);

    output.sv_position0 = sum.w * g_jitteredViewProjMat[3] + mul(sum2, (float3x4)g_jitteredViewProjMat);

    if (IsMirrored)
    {
        output.texcoord0 = input.texcoord0.xyxy * float4(-1.0, 1.0, 1.0, 1.0) + float4(1.0, 0.0, 0.0, 0.0);
    }
    else
    {
        output.texcoord0 = input.texcoord0.xyxy;
    }

    output.texcoord1 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)worldSticker));
    output.texcoord2 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord3 = sum2;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool TankClanEmblem)
{
    PS_OUTPUT output;
    bool2 condition = input.texcoord0.zw < 0.0;

    if (condition.y || condition.x)
    {
        discard;
    }

    bool2 condition1 = 1.0 - input.texcoord0.zw < 0.0;

    if (condition1.y || condition1.x)
    {
        discard;
    }

    float4 albedoMapSample = tex2D(DecalSamplerStateSampler, input.texcoord0.xy);

    output.sv_target1 = float4(0.5, 0.5, 0.5, 0.0);

    float albedoMapW;

    if (TankClanEmblem)
    {
        float factor = saturate((albedoMapSample.w - 0.1) * 1.1111112);

        albedoMapW = factor * factor * (3.0 - factor * 2.0);
    }
    else
    {
        albedoMapW = albedoMapSample.w;
    }

    float product = (g_fadeEnable * (saturate(dot(input.texcoord1, g_wHitNormal.xyz) * 8.7 - 0.74) - 1.0) + 1.0)
        * (albedoMapW * alpha);

    output.sv_target0 = float4(0.2, 0.15, 0.0, product);
    output.sv_target2 = float4(albedoMapSample.xyz, product);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform int LettersCount, uniform bool MaskEnabled)
{
    PS_OUTPUT output;

    output.sv_target0.xyz = float3(0.2, 0.15, 0.0);
    output.sv_target1 = float4(0.5, 0.5, 0.5, 0.0);

    float ratio, value4, product, product1;
    float2 product2, product3;

    if (LettersCount != 0)
    {
        bool condition = g_lettersYBounds.x < input.texcoord0.y;
        bool condition1 = input.texcoord0.y < g_lettersYBounds.y;
        float value = condition1 && condition && input.texcoord0.x < g_lettersBounds12.y
            && g_lettersBounds12.x < input.texcoord0.x ? 1.0 : 0.0;

        ratio = (input.texcoord0.y - g_lettersYBounds.x) / (g_lettersYBounds.y - g_lettersYBounds.x);
        product = value * lerp(g_letter0.x, g_letter0.z, (input.texcoord0.x - g_lettersBounds12.x)
            / (g_lettersBounds12.y - g_lettersBounds12.x));
        product1 = value * lerp(g_letter0.y, g_letter0.w, ratio);
        product2 = value * (g_letter0.zw - g_letter0.xy);

        if (LettersCount >= 2)
        {
            float value1 = condition1 && condition && input.texcoord0.x < g_lettersBounds12.w
                && g_lettersBounds12.z < input.texcoord0.x ? 1.0 : 0.0;

            product += value1 * lerp(g_letter1.x, g_letter1.z, (input.texcoord0.x - g_lettersBounds12.z)
                / (g_lettersBounds12.w - g_lettersBounds12.z));
            product1 += value1 * lerp(g_letter1.y, g_letter1.w, ratio);
            product2 += value1 * (g_letter1.zw - g_letter1.xy);

            if (LettersCount >= 3)
            {
                float value2 = condition1 && condition && input.texcoord0.x < g_lettersBounds34.y
                    && g_lettersBounds34.x < input.texcoord0.x ? 1.0 : 0.0;

                product += lerp(g_letter2.x, g_letter2.z, (input.texcoord0.x - g_lettersBounds34.x)
                    / (g_lettersBounds34.y - g_lettersBounds34.x)) * value2;
                product1 += lerp(g_letter2.y, g_letter2.w, ratio) * value2;
                product2 += (g_letter2.zw - g_letter2.xy) * value2;

                if (LettersCount >= 4)
                {
                    float value3 = condition1 && condition && g_lettersBounds34.z < input.texcoord0.x
                        && input.texcoord0.x < g_lettersBounds34.w ? 1.0 : 0.0;

                    product += lerp(g_letter3.x, g_letter3.z, (input.texcoord0.x - g_lettersBounds34.z)
                        / (g_lettersBounds34.w - g_lettersBounds34.z)) * value3;
                    product1 += lerp(g_letter3.y, g_letter3.w, ratio) * value3;
                    product2 += (g_letter3.zw - g_letter3.xy) * value3;

                    if (LettersCount == 5)
                    {
                        value4 = condition1 && condition && input.texcoord0.x < g_lettersBounds5.y
                            && g_lettersBounds5.x < input.texcoord0.x ? 1.0 : 0.0;
                        product2 += (g_letter4.zw - g_letter4.xy) * value4;
                    }
                }
            }
        }

        product3 = product2 * ddx(input.texcoord0.xy);
    }
    else
    {
        product = 0.0;
    }

    if (LettersCount == 5)
    {
        product += lerp(g_letter4.x, g_letter4.z, (input.texcoord0.x - g_lettersBounds5.x)
            / (g_lettersBounds5.y - g_lettersBounds5.x)) * value4;
    }
    else if (LettersCount == 0)
    {
        product1 = 0.0;
    }

    float2 value5;

    if (LettersCount == 5)
    {
        product1 += lerp(g_letter4.y, g_letter4.w, ratio) * value4;
    }
    else if (LettersCount == 0)
    {
        value5 = 0.0;
    }

    float value6;

    if (LettersCount != 0)
    {
        value5 = product2 * ddy(input.texcoord0.xy);
    }
    else
    {
        value6 = 0.0;
    }

    float value7;

    if (LettersCount != 0)
    {
        value6 = product3.y;
    }
    else
    {
        value7 = 0.0;
    }

    if (LettersCount != 0)
    {
        value7 = product3.x * g_lettersYBounds.z;
    }

    float4 fontMapSample = tex2Dgrad(g_fontMapSmlSampler, float2(product, product1), float2(value7, value6), value5);
    float product4 = fontMapSample.w * alpha;
    float value8 = input.texcoord0.x < g_shadedLettersBounds.y && g_shadedLettersBounds.x < input.texcoord0.x
        ? product4 * 0.2580645 : product4;

    output.sv_target2.xyz = fontMapSample.xyz;

    float product5;

    if (MaskEnabled)
    {
        product5 = value8 * tex2D(g_fontMaskSmlSampler, input.texcoord0.xy).x;
        output.sv_target0.w = product5;
    }
    else
    {
        output.sv_target0.w = value8;
        output.sv_target2.w = value8;
    }

    if (MaskEnabled)
    {
        output.sv_target2.w = product5;
    }

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool IsParallaxEnabled)
{
    PS_OUTPUT output;
    bool2 condition = input.texcoord0.zw < 0.0;

    if (condition.y || condition.x)
    {
        discard;
    }

    bool2 condition1 = 1.0 - input.texcoord0.zw < 0.0;

    if (condition1.y || condition1.x)
    {
        discard;
    }

    float3 gradientX = ddx(input.texcoord3);
    float3 gradientY = ddy(input.texcoord3);
    float2 gradientX1 = ddx(input.texcoord0.zw);
    float2 gradientY1 = ddy(input.texcoord0.zw);
    float3 sum = gradientX * gradientY.yzx - gradientX.yzx * gradientY;
    float dotProduct = dot(sum.yzx, sum.yzx);
    float3 product = gradientY * sum.zxy;
    float3 product1 = sum * gradientX;
    float2 ratio = (product.yz - sum.zx * gradientY.zx) / dotProduct;
    float ratio2 = (product.x - gradientY.y * sum.y) / dotProduct;
    float2 ratio1 = (product1.xz - gradientX.zy * sum.yx) / dotProduct;
    float ratio3 = (product1.y - sum.z * gradientX.x) / dotProduct;
    float dotProduct1 = dot(float2(ratio.x, ratio1.y), float2(gradientX1.x, gradientY1.x));
    float dotProduct2 = dot(float2(ratio.y, ratio1.x), float2(gradientX1.x, gradientY1.x));
    float dotProduct3 = dot(float2(ratio2, ratio3), float2(gradientX1.x, gradientY1.x));
    float dotProduct4 = dot(float2(ratio.x, ratio1.y), float2(gradientX1.y, gradientY1.y));
    float dotProduct5 = dot(float2(ratio.y, ratio1.x), float2(gradientX1.y, gradientY1.y));
    float dotProduct6 = dot(float2(ratio2, ratio3), float2(gradientX1.y, gradientY1.y));
    float value = max(length(float3(dotProduct4, dotProduct5, dotProduct6)),
        length(float3(dotProduct1, dotProduct2, dotProduct3)));
    float ratio4 = dotProduct1 / value;
    float ratio5 = dotProduct2 / value;
    float ratio6 = dotProduct3 / value;
    float ratio7 = -dotProduct4 / value;
    float ratio8 = -dotProduct5 / value;
    float ratio9 = -dotProduct6 / value;
    bool2 condition10;
    float2 value2;

    if (IsParallaxEnabled)
    {
        float3 direction = normalize(g_cameraPos.xyz - input.texcoord3);
        float3 direction1 = normalize(float3(dot(input.texcoord1, direction),
            dot(float3(ratio4, ratio5, ratio6), direction), dot(float3(ratio7, ratio8, ratio9), direction)));
        float ratio10 = 1.0 / trunc(9.0 - direction1.x * 6.0);
        float2 ratio11 = ratio10 * (direction1.yz * float2(-0.032, 0.032)) / direction1.x;
        float4 gmMapSample = tex2Dgrad(g_gmMapSmlSampler, frac(input.texcoord0.zw), float2(0.0, 0.0), float2(0.0, 0.0));
        bool condition2 = gmMapSample.w < 1.0;
        float gmMapW, value1;
        float2 sum1;

        if (condition2)
        {
            sum1 = ratio11 + input.texcoord0.zw;
            gmMapW = tex2Dgrad(g_gmMapSmlSampler, frac(sum1), float2(0.0, 0.0), float2(0.0, 0.0)).w;
            value1 = 1.0 - ratio10;
        }
        else
        {
            sum1 = input.texcoord0.zw;
            gmMapW = gmMapSample.w;
            value1 = 1.0;
        }

        bool condition3 = condition2 && gmMapW < value1;

        if (condition3)
        {
            sum1 += ratio11;
            gmMapW = tex2Dgrad(g_gmMapSmlSampler, frac(sum1), float2(0.0, 0.0), float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition4 = condition3 && gmMapW < value1;

        if (condition4)
        {
            sum1 += ratio11;
            gmMapW = tex2Dgrad(g_gmMapSmlSampler, frac(sum1), float2(0.0, 0.0), float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition5 = condition4 && gmMapW < value1;

        if (condition5)
        {
            sum1 += ratio11;
            gmMapW = tex2Dgrad(g_gmMapSmlSampler, frac(sum1), float2(0.0, 0.0), float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition6 = condition5 && gmMapW < value1;

        if (condition6)
        {
            sum1 += ratio11;
            gmMapW = tex2Dgrad(g_gmMapSmlSampler, frac(sum1), float2(0.0, 0.0), float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition7 = condition6 && gmMapW < value1;

        if (condition7)
        {
            sum1 += ratio11;
            gmMapW = tex2Dgrad(g_gmMapSmlSampler, frac(sum1), float2(0.0, 0.0), float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition8 = condition7 && gmMapW < value1;

        if (condition8)
        {
            sum1 += ratio11;
            gmMapW = tex2Dgrad(g_gmMapSmlSampler, frac(sum1), float2(0.0, 0.0), float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition9 = condition8 && gmMapW < value1;

        if (condition9)
        {
            sum1 += ratio11;
            gmMapW = tex2Dgrad(g_gmMapSmlSampler, frac(sum1), float2(0.0, 0.0), float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        if (condition9 && gmMapW < value1)
        {
            sum1 += ratio11;
            gmMapW = tex2Dgrad(g_gmMapSmlSampler, frac(sum1), float2(0.0, 0.0), float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        float4 gmMapSample1 = tex2Dgrad(g_gmMapSmlSampler, frac(sum1 - ratio11), float2(0.0, 0.0), float2(0.0, 0.0));
        float sum2 = gmMapW - value1;

        value2 = frac(sum1 - sum2 / (sum2 - (gmMapSample1.w - (ratio10 + value1))) * ratio11);
        condition10 = 0.0078 < value2 && value2 < 0.9922;
    }
    else
    {
        value2 = input.texcoord0.xy;
    }

    float4 albedoMapSample = g_albedoMap.Sample(DecalSamplerState_shared, value2);
    float2 sum3 = g_normalMap.Sample(DecalSamplerState_shared, value2).yw * 2.0 - 1.0;
    float product2 = ratio8 * sum3.x;
    float product3 = ratio9 * sum3.x;
    float sum4 = sum3.y * ratio4 + ratio7 * sum3.x;
    float3 product4 = sqrt(1.0 - min(dot(sum3.yx, sum3.yx), 1.0)) * input.texcoord1;
    float product5 = albedoMapSample.w * alpha;

    if (IsParallaxEnabled)
    {
        product5 *= condition10.y && condition10.x ? 1.0 : 0.0;
    }

    float product6 = (g_fadeEnable * (saturate(dot(input.texcoord1, g_wHitNormal.xyz) * 8.7 - 0.74) - 1.0) + 1.0)
        * product5;

    output.sv_target0 = float4(g_gmMap.Sample(DecalSamplerState_shared, value2).xy, 0.0, product6);
    output.sv_target1 = float4(normalize(float3(product4.x + sum4, product4.y + (sum3.y * ratio5 + product2),
        product4.z + (sum3.y * ratio6 + product3))) * 0.5 + 0.5, product6);
    output.sv_target2 = float4(albedoMapSample.xyz, product6);

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT input, uniform int LettersCount, uniform bool MaskEnabled)
{
    PS_OUTPUT_1 output;
    bool condition2 = 2 >= g_lightingQuality;
    float ratio, value4, product, product1;
    float2 product2, product3;

    if (LettersCount != 0)
    {
        bool condition = g_lettersYBounds.x < input.texcoord0.y;
        bool condition1 = input.texcoord0.y < g_lettersYBounds.y;
        float value = condition1 && condition && input.texcoord0.x < g_lettersBounds12.y
            && g_lettersBounds12.x < input.texcoord0.x ? 1.0 : 0.0;

        ratio = (input.texcoord0.y - g_lettersYBounds.x) / (g_lettersYBounds.y - g_lettersYBounds.x);
        product = value * lerp(g_letter0.x, g_letter0.z, (input.texcoord0.x - g_lettersBounds12.x)
            / (g_lettersBounds12.y - g_lettersBounds12.x));
        product1 = value * lerp(g_letter0.y, g_letter0.w, ratio);
        product2 = value * (g_letter0.zw - g_letter0.xy);

        if (LettersCount >= 2)
        {
            float value1 = condition1 && condition && input.texcoord0.x < g_lettersBounds12.w
                && g_lettersBounds12.z < input.texcoord0.x ? 1.0 : 0.0;

            product += value1 * lerp(g_letter1.x, g_letter1.z, (input.texcoord0.x - g_lettersBounds12.z)
                / (g_lettersBounds12.w - g_lettersBounds12.z));
            product1 += value1 * lerp(g_letter1.y, g_letter1.w, ratio);
            product2 += value1 * (g_letter1.zw - g_letter1.xy);

            if (LettersCount >= 3)
            {
                float value2 = condition1 && condition && input.texcoord0.x < g_lettersBounds34.y
                    && g_lettersBounds34.x < input.texcoord0.x ? 1.0 : 0.0;

                product += lerp(g_letter2.x, g_letter2.z, (input.texcoord0.x - g_lettersBounds34.x)
                    / (g_lettersBounds34.y - g_lettersBounds34.x)) * value2;
                product1 += lerp(g_letter2.y, g_letter2.w, ratio) * value2;
                product2 += (g_letter2.zw - g_letter2.xy) * value2;

                if (LettersCount >= 4)
                {
                    float value3 = condition1 && condition && g_lettersBounds34.z < input.texcoord0.x
                        && input.texcoord0.x < g_lettersBounds34.w ? 1.0 : 0.0;

                    product += lerp(g_letter3.x, g_letter3.z, (input.texcoord0.x - g_lettersBounds34.z)
                        / (g_lettersBounds34.w - g_lettersBounds34.z)) * value3;
                    product1 += lerp(g_letter3.y, g_letter3.w, ratio) * value3;
                    product2 += (g_letter3.zw - g_letter3.xy) * value3;

                    if (LettersCount == 5)
                    {
                        value4 = condition1 && condition && input.texcoord0.x < g_lettersBounds5.y
                            && g_lettersBounds5.x < input.texcoord0.x ? 1.0 : 0.0;
                        product2 += (g_letter4.zw - g_letter4.xy) * value4;
                    }
                }
            }
        }

        product3 = product2 * ddx(input.texcoord0.xy);
    }
    else
    {
        product = 0.0;
    }

    if (LettersCount == 5)
    {
        product += lerp(g_letter4.x, g_letter4.z, (input.texcoord0.x - g_lettersBounds5.x)
            / (g_lettersBounds5.y - g_lettersBounds5.x)) * value4;
    }
    else if (LettersCount == 0)
    {
        product1 = 0.0;
    }

    float2 value5;

    if (LettersCount == 5)
    {
        product1 += lerp(g_letter4.y, g_letter4.w, ratio) * value4;
    }
    else if (LettersCount == 0)
    {
        value5 = 0.0;
    }

    float value6;

    if (LettersCount != 0)
    {
        value5 = product2 * ddy(input.texcoord0.xy);
    }
    else
    {
        value6 = 0.0;
    }

    float value7;

    if (LettersCount != 0)
    {
        value6 = product3.y;
    }
    else
    {
        value7 = 0.0;
    }

    if (LettersCount != 0)
    {
        value7 = product3.x * g_lettersYBounds.z;
    }

    float4 fontMapSample = tex2Dgrad(g_fontMapSmlSampler, float2(product, product1), float2(value7, value6), value5);
    float product4 = fontMapSample.w * alpha;
    float value8 = input.texcoord0.x < g_shadedLettersBounds.y && g_shadedLettersBounds.x < input.texcoord0.x
        ? product4 * 0.2580645 : product4;

    output.sv_target0.xyz = (g_stickerLuminance.x * (condition2 ? 1.0 : 0.0)
        + (condition2 ? 0.0 : g_stickerLuminance.y) + 1.0) * (fontMapSample.x * g_stickerColor.xyz);

    if (MaskEnabled)
    {
        output.sv_target0.w = value8 * tex2D(g_fontMaskSmlSampler, input.texcoord0.xy).x;
    }
    else
    {
        output.sv_target0.w = value8;
    }

    return output;
}

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float4 emissionMapSample = tex2D(g_emissionMapSampler, input.texcoord0.xy);
    float3 emissionMapXyz;

    if (emissionMapSample.w != 1.0)
    {
        emissionMapXyz = emissionMapSample.xyz
            * tex2Dlod(g_emissionPatternSampler,
            float4(float2(frac(g_time.x * g_emissionAnimationSpeed + emissionMapSample.w), 0.5), 0.0, 0.0)).x;
    }
    else
    {
        emissionMapXyz = emissionMapSample.xyz;
    }

    output.sv_target0 = float4(emissionMapXyz * g_emissionHDRBrightness * g_avgLumTex.Load(int3(0, 0, 0)).x * alpha,
        1.0);

    return output;
}

technique Deferred
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry1(g_tankClanEmblem);
    }
}

technique DeferredCounterSticker
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry2(g_lettersCount, g_maskEnabled);
    }
}

technique DeferredDamageSticker
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry3(g_isParallaxEnabled);
    }
}

technique DeferredEmissiveCounterSticker
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry4(g_lettersCount, g_maskEnabled);
    }
}

technique DeferredEmissiveSticker
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

