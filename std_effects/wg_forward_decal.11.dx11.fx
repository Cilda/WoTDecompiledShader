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
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_emissionParams;
uint g_receiverId;
float4 g_atlasSize;
float4x4 worldSticker;
float4 g_uv;
float alpha;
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
selection bool g_isMirrored = false : [true, false];
selection bool g_tankClanEmblem = false : [true, false];
selection int g_lettersCount = 0 : [0, 1, 2, 3, 4, 5];
selection bool g_maskEnabled = false : [true, false];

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
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D g_atlasMap0;
Texture2D g_atlasMap1;
Texture2D g_atlasMap2;
Texture2D g_emissionTexture;
Texture2D g_backbufferDepth;
Texture2D g_fontMap;
Texture2D g_fontMask;

sampler g_atlasMap0SmlSampler = sampler_state
{
    Texture = g_atlasMap0;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_emissionTextureSampler = sampler_state
{
    Texture = g_emissionTexture;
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

sampler g_fontMapSmlSampler = sampler_state
{
    Texture = g_fontMap;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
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
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
        BorderColor = 0;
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
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float3 direction = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)worldSticker));
    float4 sum = input.position0.w * worldSticker[3] + mul(input.position0.xyz, (float3x4)worldSticker);
    float3 sum1 = g_cameraPos.xyz - sum.xyz;
    float dotProduct = dot(sum1, direction);
    float value2 = min(dot(sum1, sum1), 144.0);
    float3 sum2 = (g_decalsBufferEnable ? value2 * 0.00034722223 + dotProduct * 0.14400001 / value2 : value2
        * 0.00034722223) * normalize(sum1) + sum.xyz;
    float4 factor = saturate((sum2.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value3 = max(factor.yw, factor.xz);
    float value4 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value3.y, value3.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum2.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float3 sum4 = sum2 - g_cameraPos.xyz;
    float dotProduct1 = dot(sum4, sum4);
    float product = (0.001 < abs(sum4.y) ? sum4.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value5 = rsqrt(dotProduct1);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct1 * value5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value4);
    float sum5 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product1 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = sum.w * g_viewProjMat[3] + mul(sum2, (float3x4)g_viewProjMat);
    output.texcoord1 = direction;
    output.texcoord2 = float4(condition ? product1 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product1, condition ? sum5 * g_localFogForwardParams.w : sum5);
    output.texcoord3 = sum2;

    float2 sum3;

    if (IsMirrored)
    {
        sum3 = input.texcoord0 * float2(-1.0, 1.0) + float2(1.0, 0.0);
    }
    else
    {
        sum3 = input.texcoord0;
    }

    output.texcoord0.xy = sum3 * g_uv.xy + g_uv.zw;

    if (IsMirrored)
    {
        output.texcoord0.zw = sum3;
    }
    else
    {
        output.texcoord0.zw = input.texcoord0;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool TankClanEmblem)
{
    PS_OUTPUT output;
    float4 atlasMap0Sample = tex2D(g_atlasMap0SmlSampler, input.texcoord0.xy);
    float atlasMap0W;

    if (TankClanEmblem)
    {
        float factor = saturate((atlasMap0Sample.w - 0.1) * 1.1111112);

        atlasMap0W = factor * factor * (3.0 - factor * 2.0);
    }
    else
    {
        atlasMap0W = atlasMap0Sample.w;
    }

    output.sv_target0 = float4((saturate(dot(-g_sunLight.m_dir, normalize(input.texcoord1))) * g_sunLight.m_color.xyz
        + g_sunLight.m_ambient.xyz) * atlasMap0Sample.xyz * input.texcoord2.w + input.texcoord2.xyz, atlasMap0W
        * alpha);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform int LettersCount, uniform bool MaskEnabled)
{
    PS_OUTPUT output;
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

    output.sv_target0.xyz = (saturate(dot(-g_sunLight.m_dir, normalize(input.texcoord1))) * g_sunLight.m_color.xyz
        + g_sunLight.m_ambient.xyz) * fontMapSample.xyz * input.texcoord2.w + input.texcoord2.xyz;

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

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float3 sum = saturate(dot(-g_sunLight.m_dir, normalize(input.texcoord1))) * g_sunLight.m_color.xyz
        + g_sunLight.m_ambient.xyz;
    float4 atlasMap0Sample = tex2D(g_atlasMap0SmlSampler, input.texcoord0.xy);

    output.sv_target0 = float4(sum * saturate(saturate(atlasMap0Sample.y - 0.2) + atlasMap0Sample.xyz)
        * input.texcoord2.w + input.texcoord2.xyz, atlasMap0Sample.w * alpha);

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 emissionTextureSample = tex2D(g_emissionTextureSampler, input.texcoord0.zw);

    output.sv_target0 = float4(emissionTextureSample.xyz * (emissionTextureSample.w * g_emissionParams.y),
        emissionTextureSample.w);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform int LettersCount, uniform bool MaskEnabled)
{
    PS_OUTPUT output;
    float dotProduct = dot(-g_sunLight.m_dir, normalize(input.texcoord1));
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

    output.sv_target0.xyz = (saturate(dotProduct) * g_sunLight.m_color.xyz + g_sunLight.m_ambient.xyz)
        * fontMapSample.xyz * g_stickerColor.xyz * (g_stickerLuminance.y + 1.0) * input.texcoord2.w
        + input.texcoord2.xyz;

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

technique Forward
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_tankClanEmblem);
    }
}

technique ForwardCounterSticker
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry2(g_lettersCount, g_maskEnabled);
    }
}

technique ForwardDamageSticker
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique ForwardEmission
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_tankClanEmblem);
    }
    pass AdditiveEmission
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

technique ForwardEmissiveCounterSticker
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry5(g_lettersCount, g_maskEnabled);
    }
}

