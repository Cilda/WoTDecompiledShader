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
float4 g_offsetMask;
float4 g_visibilityMask;
float4 g_backColor;
float4 g_offset;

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
selection bool g_bUseAlphaBlend = false : [true, false];
selection int g_channel = -1 : [-1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];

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
Texture2D g_srcMap;
Texture2D g_debugVisTexture;

sampler g_GBufferChannel0Sampler = sampler_state
{
    Texture = g_GBufferChannel0;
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

sampler g_GBufferChannel1Sampler = sampler_state
{
    Texture = g_GBufferChannel1;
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

sampler g_GBufferChannel2Sampler = sampler_state
{
    Texture = g_GBufferChannel2;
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

sampler g_GBufferChannel4Sampler = sampler_state
{
    Texture = g_GBufferChannel4;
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

sampler g_debugVisSampler = sampler_state
{
    Texture = g_debugVisTexture;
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

sampler g_hierarchicalZMapSampler = sampler_state
{
    Texture = g_hierarchicalZMap;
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

sampler g_srcMapSampler = sampler_state
{
    Texture = g_srcMap;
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

static const float4 fxo_table1_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool BUseAlphaBlend)
{
    PS_OUTPUT output;
    uint3 value = uint3(g_offsetMask.xyz);
    float4 srcMapSample = tex2D(g_srcMapSampler, input.texcoord1);
    float product = dot(srcMapSample, fxo_table1_0[value.x]) * g_visibilityMask.x;
    float product1 = dot(srcMapSample, fxo_table1_0[value.y]) * g_visibilityMask.y;
    float product2 = dot(srcMapSample, fxo_table1_0[value.z]) * g_visibilityMask.z;

    output.sv_target0.w = 0.0;

    if (BUseAlphaBlend)
    {
        float sum = 1.0 - srcMapSample.w;

        output.sv_target0.xyz = float3(g_backColor.x * sum + (product * srcMapSample.w + g_offset.x), g_backColor.y
            * sum + (product1 * srcMapSample.w + g_offset.y), g_backColor.z * sum
            + (product2 * srcMapSample.w + g_offset.z));
    }
    else
    {
        output.sv_target0.xyz = float3(product + g_offset.x, product1 + g_offset.y, product2 + g_offset.z);
    }

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform int Channel)
{
    PS_OUTPUT output;

    output.sv_target0.w = 0.0;

    bool condition2, condition3, condition5;
    float value9, value10, value11, value12, sum1;
    float2 sum, value8;
    float3 product1;
    float4 gBufferChannel0Sample, debugVisTextureSample, gBufferChannel2Sample;

    if (Channel != -1)
    {
        float2 product = saturate(input.texcoord1) * g_DRRParams.xy;

        if (Channel == 5)
        {
            product1 = tex2Dlod(g_GBufferChannel4Sampler, float4(product, 0.0, 0.0)).xyz * 5.0;
        }
        else
        {
            bool condition4;
            float4 gBufferChannel1Sample;

            if (Channel == 3 || Channel == 4 || Channel == 6 || Channel == 8 || Channel == 9 || Channel == 11
                || Channel == 12)
            {
                gBufferChannel0Sample = tex2Dlod(g_GBufferChannel0Sampler, float4(product, 0.0, 0.0));

                if (Channel == 12)
                {
                    debugVisTextureSample = tex2Dlod(g_debugVisSampler, float4(product, 0.0, 0.0));
                }

                if (Channel == 6 || Channel == 8 || Channel == 9 || Channel == 11 || Channel == 12)
                {
                    float value = ceil(gBufferChannel0Sample.w * 255.0);
                    float value1 = value >= 128.0 ? value - 128.0 : value;
                    float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
                    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;
                    int value4 = int(value3) / 8;
                    float value5;
                    float3 value6;

                    if (Channel == 6 || Channel == 8 || Channel == 11 || Channel == 12)
                    {
                        value5 = float(value4);

                        if (Channel == 8)
                        {
                            value4 = int(value3 - value5 * 8.0);

                            bool condition = value4 == 6;

                            value6 = value4 == 3 ? float3(0.0, 0.5, 0.4) : value4 == 4 ? float3(0.4, 0.4, 0.5)
                                : value4 == 5 ? float3(0.5, 0.4, 0.4) : condition ? float3(1.0, 1.0, 0.0)
                                : float3(0.5, 0.5, 0.4);
                        }
                    }

                    if (Channel == 8 || Channel == 9)
                    {
                        bool condition1 = value4 == 2;

                        condition2 = value4 == 1;
                        condition3 = value4 == 0;

                        if (Channel == 8)
                        {
                            value9 = condition1 ? 0.5 : value6.y;
                        }
                        else
                        {
                            value9 = 0.5;
                        }

                        float2 value7;

                        if (Channel == 8)
                        {
                            value7 = value6.xz;
                        }
                        else
                        {
                            value7 = float2(0.0, 0.4);
                        }

                        value8 = condition3 ? 0.0 : condition2 ? 0.25 : condition1
                            ? float2(Channel == 8 ? 0.0 : 1.0, 0.2) : value7;
                    }
                    else
                    {
                        if (Channel == 6 || Channel == 11)
                        {
                            condition4 = value5 == 1.0;
                        }

                        if (Channel == 6 || Channel == 12)
                        {
                            condition5 = value5 == 2.0;

                            if (Channel == 6)
                            {
                                value10 = condition5 || condition4 ? 0.0 : gBufferChannel0Sample.z;
                            }
                        }
                    }
                }
            }
            else if (Channel == 2 || Channel == 7)
            {
                gBufferChannel1Sample = tex2Dlod(g_GBufferChannel1Sampler, float4(product, 0.0, 0.0));

                if (Channel == 2)
                {
                    float3 product2 = normalize(gBufferChannel1Sample.xyz * 2.0 - 1.0) * 0.5;

                    sum = product2.yz + 0.5;
                    value11 = product2.x;
                }
            }

            float gBufferChannel1W;

            if (Channel == 12)
            {
                value11 = -saturate(debugVisTextureSample.y - 0.5) * 2.0;
            }
            else if (Channel == 7)
            {
                gBufferChannel1W = gBufferChannel1Sample.w;
            }
            else if (Channel == 11)
            {
                gBufferChannel1W = condition4 ? gBufferChannel0Sample.z : 0.0;
            }

            if (Channel == 12)
            {
                gBufferChannel1W = saturate(debugVisTextureSample.y * 2.0);
            }

            if (Channel == 7 || Channel == 11 || Channel == 12)
            {
                sum1 = 1.0 - gBufferChannel1W;
            }
            else if (Channel == 1 || Channel == 10)
            {
                gBufferChannel2Sample = tex2Dlod(g_GBufferChannel2Sampler, float4(product, 0.0, 0.0));
            }
            else if (Channel == 0)
            {
                value12 = sqrt(abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x));
                output.sv_target0.x = value12;
            }
        }
    }
    else
    {
        output.sv_target0.x = 0.0;
    }

    if (Channel == 1)
    {
        output.sv_target0.x = gBufferChannel2Sample.x;
    }
    else if (Channel == 2 || Channel == 12)
    {
        output.sv_target0.x = value11 + (Channel == 2 ? 0.5 : 1.0);
    }
    else if (Channel == 3)
    {
        output.sv_target0.x = gBufferChannel0Sample.y;
    }
    else if (Channel == 4)
    {
        output.sv_target0.x = gBufferChannel0Sample.x;
    }
    else if (Channel == 5)
    {
        output.sv_target0.x = product1.x;
    }
    else if (Channel == 6)
    {
        output.sv_target0.x = value10;
    }
    else if (Channel == 7 || Channel == 11)
    {
        output.sv_target0.x = sum1;
    }
    else if (Channel == 8 || Channel == 9)
    {
        output.sv_target0.x = value8.x;
    }
    else if (Channel == 10)
    {
        output.sv_target0.x = gBufferChannel2Sample.w;
        output.sv_target0.y = gBufferChannel2Sample.w;
    }
    else if (Channel == -1)
    {
        output.sv_target0.y = 0.0;
    }
    else
    {
        output.sv_target0.y = value12;
    }

    if (Channel == 1)
    {
        output.sv_target0.y = gBufferChannel2Sample.y;
    }
    else if (Channel == 2)
    {
        output.sv_target0.y = sum.x;
    }
    else if (Channel == 3)
    {
        output.sv_target0.y = gBufferChannel0Sample.y;
    }
    else if (Channel == 4)
    {
        output.sv_target0.y = gBufferChannel0Sample.x;
    }
    else if (Channel == 5)
    {
        output.sv_target0.y = product1.y;
    }
    else if (Channel == 6)
    {
        output.sv_target0.y = value10;
    }
    else if (Channel == 7 || Channel == 11 || Channel == 12)
    {
        output.sv_target0.y = sum1;
    }
    else if (Channel == 8 || Channel == 9)
    {
        output.sv_target0.y = condition3 ? 0.0 : condition2 ? 0.25 : value9;
        output.sv_target0.z = value8.y;
    }
    else if (Channel == -1)
    {
        output.sv_target0.z = 0.0;
    }
    else if (Channel == 0)
    {
        output.sv_target0.z = value12;
    }

    if (Channel == 1)
    {
        output.sv_target0.z = gBufferChannel2Sample.z;
    }
    else if (Channel == 2)
    {
        output.sv_target0.z = sum.y;
    }
    else if (Channel == 3)
    {
        output.sv_target0.z = gBufferChannel0Sample.y;
    }
    else if (Channel == 4)
    {
        output.sv_target0.z = gBufferChannel0Sample.x;
    }
    else if (Channel == 5)
    {
        output.sv_target0.z = product1.z;
    }
    else if (Channel == 6)
    {
        output.sv_target0.z = value10;
    }
    else if (Channel == 7 || Channel == 11)
    {
        output.sv_target0.z = sum1;
    }
    else if (Channel == 10)
    {
        output.sv_target0.z = gBufferChannel2Sample.w;
    }
    else if (Channel == 12)
    {
        output.sv_target0.z = saturate((condition5 ? gBufferChannel0Sample.z : 0.0) + debugVisTextureSample.x);
    }

    return output;
}

technique Transfer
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_bUseAlphaBlend);
    }
}

technique VisChannel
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_channel);
    }
}

