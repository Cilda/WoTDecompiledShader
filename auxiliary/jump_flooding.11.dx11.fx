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
uint g_width;
uint g_height;
int g_stepAmount;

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
Texture2D g_distanceMapStatic;
Texture2D g_jfaSource;
RWTexture2D g_jfaResult;
RWTexture2D g_distanceMap;

[numthreads(8, 8, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    g_distanceMap[dispatchThreadID.xy] = length(float2(dispatchThreadID.xy)
        - g_jfaSource.Load(int3(int2(dispatchThreadID.xy), 0)).xy);
}

[numthreads(8, 8, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint value = g_width + 0xffffffffu;
    uint value1 = g_height + 0xffffffffu;

    if (0.001 >= g_distanceMapStatic.Load(int3(int(min(value, dispatchThreadID.x)),
        int(min(value1, dispatchThreadID.y)), 0)).x)
    {
        g_jfaResult[dispatchThreadID.xy] = float4(-1.0, -1.0, -1.0, -1.0);
    }
    else
    {
        uint3 value2 = dispatchThreadID.xyx + uint3(0xffffffffu, 0xffffffffu, 0u);
        uint value4 = min(value1, value2.y);
        uint2 value3 = min(value, value2.xz);
        float4 distanceMapStaticSample = g_distanceMapStatic.Load(int3(int(value3.x), int(value4), 0));
        float4 distanceMapStaticSample1 = g_distanceMapStatic.Load(int3(int(value3.y), int(value4), 0));
        uint2 value5 = dispatchThreadID.xy + uint2(1u, 0u);
        uint value6 = min(value1, value5.y);
        uint value7 = min(value, value5.x);
        float4 distanceMapStaticSample2 = g_distanceMapStatic.Load(int3(int(value7), int(value4), 0));
        float4 distanceMapStaticSample3 = g_distanceMapStatic.Load(int3(int(value3.x), int(value6), 0));
        uint value8 = min(value1, dispatchThreadID.y + 1u);
        float4 distanceMapStaticSample4 = g_distanceMapStatic.Load(int3(int(value3.x), int(value8), 0));
        float4 distanceMapStaticSample5 = g_distanceMapStatic.Load(int3(int(value7), int(value8), 0));
        float sum = distanceMapStaticSample4.x + (distanceMapStaticSample3.x * 2.0 + distanceMapStaticSample.x)
            - distanceMapStaticSample2.x - g_distanceMapStatic.Load(int3(int(value7), int(value6), 0)).x * 2.0
            - distanceMapStaticSample5.x;
        float sum1 = distanceMapStaticSample2.x + (distanceMapStaticSample1.x * 2.0 + distanceMapStaticSample.x)
            - distanceMapStaticSample4.x - g_distanceMapStatic.Load(int3(int(value3.y), int(value8), 0)).x * 2.0
            - distanceMapStaticSample5.x;

        if (0.001 < sqrt(sum * sum + sum1 * sum1))
        {
            g_jfaResult[dispatchThreadID.xy] = float4(float2(dispatchThreadID.xy), 0.0, 1.0);
        }
        else
        {
            g_jfaResult[dispatchThreadID.xy] = float4(-1.0, -1.0, -1.0, -1.0);
        }
    }
}

[numthreads(8, 8, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    int2 value = int2(dispatchThreadID.xy) - g_stepAmount;
    bool2 condition = value < 0;
    float value2;
    float2 value1;

    if (!(value.y >= int(g_height) || value.x >= int(g_width) || condition.y || condition.x))
    {
        float4 jfaSourceSample = g_jfaSource.Load(int3(value, 0));
        float2 sum = float2(int2(dispatchThreadID.xy)) - jfaSourceSample.xy;
        float dotProduct = dot(sum, sum);
        bool condition1 = dotProduct < 16777216.0;

        value1 = condition1 ? jfaSourceSample.xy : -1.0;
        value2 = condition1 ? dotProduct : 16777216.0;
    }
    else
    {
        value1 = -1.0;
        value2 = 16777216.0;
    }

    int3 value3 = g_stepAmount * int3(1, -1, 0);
    int3 value4 = value3 + int3(dispatchThreadID.xyx);
    bool2 condition2 = value4.xy < 0;
    bool2 condition3 = value4.xz >= int(g_width);
    bool2 condition4 = value4.y >= int(g_height) || condition3;

    if (!(condition2.y || condition4.y))
    {
        float4 jfaSourceSample1 = g_jfaSource.Load(int3(value4.zy, 0));
        float2 sum1 = float2(int2(dispatchThreadID.xy)) - jfaSourceSample1.xy;
        float dotProduct1 = dot(sum1, sum1);
        bool condition5 = dotProduct1 < value2;

        value1 = condition5 ? jfaSourceSample1.xy : value1;
        value2 = condition5 ? dotProduct1 : value2;
    }

    if (!(condition4.x || condition2.y || condition2.x))
    {
        float4 jfaSourceSample2 = g_jfaSource.Load(int3(value4.xy, 0));
        float2 sum2 = float2(int2(dispatchThreadID.xy)) - jfaSourceSample2.xy;
        float dotProduct2 = dot(sum2, sum2);
        bool condition6 = dotProduct2 < value2;

        value1 = condition6 ? jfaSourceSample2.xy : value1;
        value2 = condition6 ? dotProduct2 : value2;
    }

    int3 value5 = value3 + int3(dispatchThreadID.yxy);
    bool2 condition7 = value5.xy < 0;
    bool2 condition8 = value5.xz >= int(g_height);
    bool2 condition9 = condition8 || value5.y >= int(g_width);

    if (!(condition7.y || condition9.y))
    {
        float4 jfaSourceSample3 = g_jfaSource.Load(int3(value5.yz, 0));
        float2 sum3 = float2(int2(dispatchThreadID.xy)) - jfaSourceSample3.xy;
        float dotProduct3 = dot(sum3, sum3);
        bool condition10 = dotProduct3 < value2;

        value2 = condition10 ? dotProduct3 : value2;
        value1 = condition10 ? jfaSourceSample3.xy : value1;
    }

    if (!(int(dispatchThreadID.y) >= int(g_height) || int(dispatchThreadID.x) >= int(g_width)))
    {
        float4 jfaSourceSample4 = g_jfaSource.Load(int3(int2(dispatchThreadID.xy), 0));
        float2 sum4 = float2(int2(dispatchThreadID.xy)) - jfaSourceSample4.xy;
        float dotProduct4 = dot(sum4, sum4);
        bool condition11 = dotProduct4 < value2;

        value2 = condition11 ? dotProduct4 : value2;
        value1 = condition11 ? jfaSourceSample4.xy : value1;
    }

    bool2 condition12 = condition8 || condition3.yx;

    if (!(condition2.x || condition12.y))
    {
        float4 jfaSourceSample5 = g_jfaSource.Load(int3(value4.x, value5.z, 0));
        float2 sum5 = float2(int2(dispatchThreadID.xy)) - jfaSourceSample5.xy;
        float dotProduct5 = dot(sum5, sum5);
        bool condition13 = dotProduct5 < value2;

        value2 = condition13 ? dotProduct5 : value2;
        value1 = condition13 ? jfaSourceSample5.xy : value1;
    }

    if (!(condition9.x || condition7.x || condition7.y))
    {
        float4 jfaSourceSample6 = g_jfaSource.Load(int3(value5.yx, 0));
        float2 sum6 = float2(int2(dispatchThreadID.xy)) - jfaSourceSample6.xy;
        float dotProduct6 = dot(sum6, sum6);
        bool condition14 = dotProduct6 < value2;

        value2 = condition14 ? dotProduct6 : value2;
        value1 = condition14 ? jfaSourceSample6.xy : value1;
    }

    if (!(condition7.x || condition12.x))
    {
        float4 jfaSourceSample7 = g_jfaSource.Load(int3(value4.z, value5.x, 0));
        float2 sum7 = float2(int2(dispatchThreadID.xy)) - jfaSourceSample7.xy;
        float dotProduct7 = dot(sum7, sum7);
        bool condition15 = dotProduct7 < value2;

        value2 = condition15 ? dotProduct7 : value2;
        value1 = condition15 ? jfaSourceSample7.xy : value1;
    }

    int2 value6 = int2(dispatchThreadID.xy) + g_stepAmount;
    bool2 condition16 = value6 < 0;

    if (!(value6.y >= int(g_height) || value6.x >= int(g_width) || condition16.y || condition16.x))
    {
        float4 jfaSourceSample8 = g_jfaSource.Load(int3(value6, 0));
        float2 sum8 = float2(int2(dispatchThreadID.xy)) - jfaSourceSample8.xy;

        value1 = dot(sum8, sum8) < value2 ? jfaSourceSample8.xy : value1;
    }

    g_jfaResult[dispatchThreadID.xy] = float4(value1, 0.0, 1.0);
}

technique Finalize
{
    pass Pass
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
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry0();
    }
}

technique Init
{
    pass Pass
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
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry1();
    }
}

technique Step
{
    pass Pass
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
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

