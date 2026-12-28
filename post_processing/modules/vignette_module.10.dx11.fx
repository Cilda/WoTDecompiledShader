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
float4 g_tintColor;
float4 g_vignetteParams;
float g_textureRotation;
float4 g_textureScaleParams;
float g_opacity;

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
selection uint g_sdfShape = 1 : [0, 1, 2, 3, 4];
selection uint g_blendMode = 0 : [0, 1, 2];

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
Texture2D g_texture;

sampler g_textureSampler = sampler_state
{
    Texture = g_texture;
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
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform uint BlendMode, uniform uint SdfShape)
{
    PS_OUTPUT output;
    float product, ratio, product1;

    if (SdfShape == 3)
    {
        product = g_vignetteParams.x * 10.0;
        ratio = 1.0 / product;
        product1 = (input.texcoord1.y - ratio * 0.5) * ratio * 0.33333334;
    }

    float product17;

    if (SdfShape != 4)
    {
        float sum = input.texcoord1.x - g_vignetteParams.z;
        float value, sum8;

        if (SdfShape == 1 || SdfShape == 2)
        {
            value = max(g_vignetteParams.y, g_vignetteParams.x);

            if (SdfShape == 2)
            {
                sum8 = abs(sum) - g_vignetteParams.x;
            }
        }

        float sum1, sum6, sum2, sum7;

        if (SdfShape <= 2)
        {
            sum1 = input.texcoord1.y - g_vignetteParams.w;

            if (SdfShape == 2)
            {
                sum2 = abs(sum1) - g_vignetteParams.y;
            }
        }
        else
        {
            float product2 = ratio * ratio * abs(sum);
            float product3 = product2 * 0.25;
            float sum3 = product3 * product3 - product1 * (product1 * product1);
            float value1 = sqrt(abs(sum3));
            bool condition = 0.0 < sum3;
            float product4 = 1.0 / max(product3, value1) * min(product3, value1);
            float product5 = product4 * product4;
            float sum4 = product5 * (product5 * (product5 * (product5 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
                + 0.999866;
            float value2 = cos((product4 * sum4 + (product3 < value1 ? 1.5707964 - sum4 * product4 * 2.0 : 0.0))
                * 0.33333334);
            float product6 = sqrt(product1) * (value2 * 2.0);
            float sum5 = value1 - product2 * 0.25;
            int value3 = (0.0 < sum5 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0);
            float product7 = product2 * 0.25;
            float value4 = condition ? pow(product7 + value1, 0.33333334) - pow(abs(product7 - value1), 0.33333334)
                * float(value3) : product6;

            sum6 = abs(sum) - value4;
            sum7 = input.texcoord1.y - product * (value4 * value4);
        }

        float value20;

        if (SdfShape == 0)
        {
            value20 = length(float2(sum, sum1));
        }
        else if (SdfShape == 3)
        {
            value20 = length(float2(sum6, sum7)) * float((0.0 < sum6 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0))
                + g_vignetteParams.x;
        }

        float factor;

        if (SdfShape == 0 || SdfShape == 3)
        {
            factor = saturate(1.0 / g_vignetteParams.x * value20);
        }
        else
        {
            float value19;

            if (SdfShape == 1)
            {
                if (abs(g_vignetteParams.y - g_vignetteParams.x) >= 0.00001)
                {
                    bool condition1 = abs(sum1) < abs(sum);
                    float2 value5 = condition1 ? g_vignetteParams.xy : g_vignetteParams.yx;
                    float value6 = condition1 ? abs(sum1) : abs(sum);
                    float value7 = condition1 ? abs(sum) : abs(sum1);
                    float sum9 = value5.x * value5.x - value5.y * value5.y;
                    float ratio1 = value6 * value5.y / sum9;
                    float ratio2 = value7 * value5.x / sum9;
                    float product8 = ratio1 * ratio1;
                    float product9 = ratio2 * ratio2;
                    float sum10 = product9 + product8 - 1.0;
                    float product10 = sum10 * 0.33333334;
                    float product11 = product10 * product10;
                    float product12 = product10 * product11;
                    float product13 = product9 * product8;
                    float sum11 = product13 * 2.0 + product12;
                    float sum12 = product11 * product10 + product13;
                    float sum13 = ratio1 * product9 + ratio1;
                    float value17;

                    if (sum12 < 0.0)
                    {
                        float ratio3 = sum11 / product12;
                        float value8 = sqrt(1.0 - abs(ratio3));
                        float sum14 = ((0.074261 - abs(ratio3) * 0.0187293) * abs(ratio3) - 0.2121144) * abs(ratio3)
                            + 1.5707288;
                        float product14 = (sum14 * value8
                            + (ratio3 < -ratio3 ? 3.1415927 - value8 * sum14 * 2.0 : 0.0)) * 0.33333334;
                        float value9 = sin(product14);
                        float value10 = cos(product14);
                        float value11 = sqrt(product8 - product10 * (value10 - value9 * 1.7320508 + 2.0));
                        float value12 = sqrt(product8 - product10 * (value9 * 1.7320508 + value10 + 2.0));
                        int value13 = (0.0 < sum9 ? 1 : 0) + (sum9 < 0.0 ? -1 : 0);

                        value17 = (float(value13) * value12 + value11 + abs(sum13) / (value11 * value12) - ratio1)
                            * 0.5;
                    }
                    else
                    {
                        float dotProduct = dot(ratio2.xx, ratio1.xx);
                        float value14 = sqrt(sum12);
                        float sum15 = dotProduct * value14 + sum11;
                        float value15 = float((0.0 < sum15 ? 1 : 0) + (sum15 < 0.0 ? -1 : 0));
                        float power = pow(abs(sum15), 0.33333334);
                        float sum16 = sum11 - dotProduct * value14;
                        float product15 = pow(abs(sum16), 0.33333334)
                            * float((0.0 < sum16 ? 1 : 0) + (sum16 < 0.0 ? -1 : 0));
                        float sum17 = product8 * 2.0 + (-value15 * power - product15 - sum10 * 1.3333334);
                        float product16 = (value15 * power - product15) * 1.7320508;
                        float value16 = sqrt(sum17 * sum17 + product16 * product16);
                        float sum18 = value16 - sum17;

                        value17 = (product16 / sqrt(sum18) + sum13 * 2.0 / value16 - ratio1) * 0.5;
                    }

                    float value18 = sqrt(1.0 - value17 * value17);
                    float sum19 = value5.y * value17 - value6;
                    float sum20 = value5.x * value18 - value7;
                    float sum21 = value7 - value5.x * value18;

                    value19 = length(float2(sum19, sum20)) * float((0.0 < sum21 ? 1 : 0) + (sum21 < 0.0 ? -1 : 0));
                }
                else
                {
                    value19 = length(float2(sum1, sum)) - g_vignetteParams.x;
                }
            }
            else
            {
                value19 = min(max(sum2, sum8), 0.0) + length(float2(max(sum8, 0.0), max(sum2, 0.0)));
            }

            factor = saturate(1.0 / value * (value + value19));
        }

        float value21 = factor * factor;

        product17 = value21 * (3.0 - factor * 2.0) * g_tintColor.w;
    }

    if (BlendMode == 0)
    {
        output.sv_target0.xyz = g_tintColor.xyz;
    }
    else if (BlendMode == 1 && SdfShape != 4)
    {
        output.sv_target0.xyz = product17 * g_tintColor.xyz;
    }
    else if (SdfShape != 4)
    {
        output.sv_target0.xyz = product17 * (g_tintColor.xyz - 1.0) + 1.0;
    }
    else if (BlendMode == 1)
    {
        output.sv_target0.xyz = 0.0;
    }
    else
    {
        output.sv_target0.xyz = 1.0;
    }

    if (SdfShape == 4)
    {
        output.sv_target0.w = 0.0;
    }
    else
    {
        output.sv_target0.w = product17;
    }

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform uint BlendMode)
{
    PS_OUTPUT output;
    float2 product = (input.texcoord1 * g_textureScaleParams.xy + (1.0 - g_textureScaleParams.xy) * 0.5
        - g_vignetteParams.zw) * g_textureScaleParams.zw;
    float4 textureSample = tex2Dlod(g_textureSampler,
        float4(float2(dot(float2(g_vignetteParams.x, g_vignetteParams.y * -1.0), product) + g_vignetteParams.z,
        dot(g_vignetteParams.yx, product) + g_vignetteParams.w), 0.0, 0.0));
    float3 product1 = textureSample.xyz * g_tintColor.xyz;
    float product2 = textureSample.w * g_opacity * g_tintColor.w;

    if (BlendMode == 0)
    {
        output.sv_target0.xyz = product1;
    }
    else if (BlendMode == 1)
    {
        output.sv_target0.xyz = product2 * product1;
    }
    else
    {
        output.sv_target0.xyz = product2 * (product1 - 1.0) + 1.0;
    }

    output.sv_target0.w = product2;

    return output;
}

technique DrawVignetteSDF
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = (int(g_blendMode) == 0) ? SRC_ALPHA : (int(g_blendMode) == 1) ? ONE : DEST_COLOR;
            DestBlend = (int(g_blendMode) == 0) ? INV_SRC_ALPHA : (int(g_blendMode) == 1) ? ONE : ZERO;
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
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_blendMode, g_sdfShape);
    }
}

technique DrawVignetteTexture
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = (int(g_blendMode) == 0) ? SRC_ALPHA : (int(g_blendMode) == 1) ? ONE : DEST_COLOR;
            DestBlend = (int(g_blendMode) == 0) ? INV_SRC_ALPHA : (int(g_blendMode) == 1) ? ONE : ZERO;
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
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry2(g_blendMode);
    }
}

