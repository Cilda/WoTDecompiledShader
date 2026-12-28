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
float4 uTransform < bool exposed = true; string name = "U Transform"; string desc = "The U-transform vector for the diffuse material"; string groupName = "Material Settings.Shading"; float4 range = {-100, 100, 0.01, 2}; > = float4(1.0, 0.0, 0.0, 0.0);
float4 vTransform < bool exposed = true; string name = "V Transform"; string desc = "The V-transform vector for the diffuse material"; string groupName = "Material Settings.Shading"; float4 range = {-100, 100, 0.01, 2}; > = float4(0.0, 1.0, 0.0, 0.0);
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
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
float4 g_redWallParams < bool exposed = true; string xName = "Distance fade (meters)"; string yName = "Wall height (meters)"; string zName = "Max alpha"; string wName = "Outside shift (meters)"; > = float4(200.0, 10.0, 0.5, 5.0);
float4 g_redWallParams2 < bool exposed = true; string xName = "Minimal height (meters)"; > = float4(2.0, 0.0, 0.0, 0.0);
float4 g_wallColor < bool exposed = true; string name = "Wall color"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 0.0, 0.0, 0.0);
float4 g_wallVisibility < bool exposed = true; string name = "Wall Sides"; string control = "Wall Sides"; string alphaMode = "None"; >;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection int g_enableDistanceFade < bool exposed = true; string name = "Mode distance fade"; > = 0 : [0, 1, 2];
selection bool g_enableStripes < bool exposed = true; string name = "Enable stripes"; > = false : [false, true];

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
Texture2D g_borderMask < bool exposed = true; string name = "Border Mask"; string groupName = "Texture Maps"; >;

sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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

sampler g_borderMaskSmlSampler = sampler_state
{
    Texture = g_borderMask;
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
    float4 texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int EnableDistanceFade)
{
    VS_OUTPUT output;
    float2 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xz;
    float2 sum = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum * g_atlasDescHM.grid.xy), 0.0));
    float2 sum1 = sum * g_atlasDescHM.grid.xy - value;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value1 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value2 = floor(atlasIndirectHMSample.x - value1 / g_atlasDescHM.grid.z);
    float sum2 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum3 = value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum4 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum2;
    float sum5 = (value1 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum3;
    float sum6 = min(sum4, sum1.x * sum4) + sum2;
    float sum7 = min(sum5, sum1.y * sum5) + sum3;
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
    float sum8 = lerp(lerp(g_atlasTilesHM.Load(int3(value5, value6, 0)).x,
        g_atlasTilesHM.Load(int3(value7, value10, value9)).x, value3), blended, value4) - 0.1;
    float2 sum9 = g_redWallParams.yw - input.texcoord0.y * g_redWallParams.yw;
    float sum10 = sum8 + sum9.x;
    float2 sum12 = (length(transformed) < 0.01 ? 0.0 : normalize(transformed)) * sum9.y + transformed;
    uint value12 = input.normal0 >> 16u & 255u;
    float value13 = float(input.normal0 >> 8u & 255u);
    float sum14 = sum10 - g_fogParams.m_centerPosition.y;
    float2 sum13 = sum12 - g_fogParams.m_centerPosition.xz;
    float4 factor = saturate((sum12.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value14 = max(factor.yw, factor.xz);
    float value15 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum10 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value14.y, value14.x) : 0.0;
    float dotProduct = dot(float3(sum13.x, sum14, sum13.y), float3(sum13.x, sum14, sum13.y));
    float product = (0.001 < abs(sum14) ? sum14 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value16 = rsqrt(dotProduct);
    float blended1 = lerp(1.0
        - min(exp2(-(max(dotProduct * value16 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value15);

    output.sv_position0 = mul(float4(float3(sum12.x, sum10, sum12.y), 1.0), g_viewProjMat);
    output.texcoord0 = float4(lerp(transformed.y, transformed.x, input.texcoord0.x), input.texcoord0.y,
        input.position0.x + 0.5, 0.5 - input.position0.z * 1.0);
    output.texcoord1 = normalize(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value13 * 0.007874016 - 1.0,
        float(value12) * 0.007874016 - 1.0));
    output.texcoord2.xz = sum12;
    output.texcoord3 = float4(blended1 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended1 * g_fogParams.m_scatterStartEnabled.y);

    float value11;

    if (EnableDistanceFade == 1)
    {
        float2 sum11 = g_cameraPos.xz - transformed;

        value11 = max((1.0 - saturate(length(float3(sum11.x, g_cameraPos.y - sum8, sum11.y)) / g_redWallParams.x))
            * g_redWallParams.y, g_redWallParams2.x);
    }
    else if (EnableDistanceFade == 2)
    {
        value11 = g_redWallParams2.x;
    }

    if (EnableDistanceFade != 0)
    {
        output.texcoord2.y = 1.0 - (1.0 - input.texcoord0.y) * (g_redWallParams.y / value11);
    }
    else
    {
        output.texcoord2.y = input.texcoord0.y;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableStripes)
{
    PS_OUTPUT output;
    bool4 condition = 0.5 < g_wallVisibility;
    bool2 condition1 = 0.99 < input.texcoord1.xz && condition.xz;
    bool2 condition2 = input.texcoord1.xz < -0.99 && condition.yw;

    if (condition2.y || condition1.y || condition2.x || condition1.x)
    {
        discard;
    }

    float factor = saturate(input.texcoord2.y);
    float product = (g_wallColor.w + 1.0) * (factor * factor * factor * g_redWallParams.z);
    float factor1 = saturate(tex2Dlod(g_EnvBRDFLutSampler,
        float4(float2(1.0, abs(normalize(g_cameraPos.xyz - input.texcoord2).y)), 0.0, 0.0)).z);
    float product1 = max(g_sh9[1].y + g_sh9[1].x - g_sh9[6].y, 0.0001) * g_wallColor.y;
    float product2 = max(g_sh9[2].y + g_sh9[2].x - g_sh9[6].z, 0.0001) * g_wallColor.z;
    float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz
        * (saturate(-g_sunLight.m_dir.y) * 0.3183099 * g_wallColor.xyz);
    float sum1 = max(g_sh9[0].y + g_sh9[0].x - g_sh9[6].x, 0.0001) * g_wallColor.x * factor1 + product3.x;

    if (EnableStripes)
    {
        float value = floor((input.texcoord0.y * g_redWallParams.y + input.texcoord0.x) * 0.7071);
        float sum = value * 2.0;
        float2 value1 = sum >= -sum ? float2(2.0, 0.5) : float2(-2.0, -0.5);

        product *= abs(frac(value1.y * value) * value1.x);
    }

    output.sv_target0 = float4(sum1, product1 * factor1 + product3.y, product2 * factor1 + product3.z,
        saturate((1.0 - tex2Dlod(g_borderMaskSmlSampler, float4(input.texcoord0.zw, 0.0, 0.0)).y) * product));

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_enableDistanceFade);
        PixelShader = compile ps_4_0 fxo_entry1(g_enableStripes);
    }
}

