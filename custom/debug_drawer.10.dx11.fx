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
float g_arrayIndex;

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
selection bool g_isTextureArray = false : [true, false];
selection bool g_useWireframe = false : [true, false];
selection bool g_zTestDisable = false : [true, false];
selection bool g_zWriteEnable = true : [true, false];
selection bool g_doubleSided = false : [true, false];
selection int g_blendMode = 0 : [0, 1, 2, 3, 4, 5, 6];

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
Texture2D colorTexture;
Texture2DArray colorTextureArray;

SamplerState arraySamplerState_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
sampler colorTextureSampler = sampler_state
{
    Texture = colorTexture;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = input.position0.w * g_viewProjMat[3] + mul(input.position0.xyz, (float3x4)g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.color0 = input.color0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool IsTextureArray)
{
    PS_OUTPUT output;
    float4 colorTextureArrayXyzw;

    if (IsTextureArray)
    {
        colorTextureArrayXyzw = colorTextureArray.Sample(arraySamplerState_shared,
            float3(input.texcoord0, g_arrayIndex));
    }
    else
    {
        colorTextureArrayXyzw = tex2D(colorTextureSampler, input.texcoord0);
    }

    output.sv_target0 = colorTextureArrayXyzw * input.color0;

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy * g_screen.zw * float2(2.0, -2.0) + float2(-1.0, 1.0), 1.0
        - input.position0.z, 1.0);
    output.texcoord0 = input.texcoord0;
    output.color0 = input.color0;

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value1.z);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.y);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample3 = g_instancingStream.Load(value);
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float dotProduct = dot(float3(sum, sum1, sum2),
        float3(instancingStreamSample3.x, instancingStreamSample2.x, instancingStreamSample1.x));
    float dotProduct1 = dot(float3(sum, sum1, sum2),
        float3(instancingStreamSample3.y, instancingStreamSample2.y, instancingStreamSample1.y));
    float sum3 = abs((dot(normalize(float4(dotProduct, dotProduct1,
        dot(float3(sum, sum1, sum2),
        float3(instancingStreamSample3.z, instancingStreamSample2.z, instancingStreamSample1.z)),
        dot(float2(sum, sum1), float2(instancingStreamSample3.w, instancingStreamSample2.w)))).xyz,
        float3(0.57735026, 0.57735026, 0.57735026)) + 1.0) * 0.5) * 0.33333334 + 0.6666667;

    output.sv_position0 = dot(input.position0.xyw, float3(instancingStreamSample3.w, instancingStreamSample2.w, 1.0))
        * g_viewProjMat[3] + mul(float3(dot(input.position0,
        float4(instancingStreamSample3.x, instancingStreamSample2.x, instancingStreamSample1.x,
        instancingStreamSample.x)),
        dot(input.position0, float4(instancingStreamSample3.y, instancingStreamSample2.y, instancingStreamSample1.y,
        instancingStreamSample.y)),
        dot(input.position0, float4(instancingStreamSample3.z, instancingStreamSample2.z, instancingStreamSample1.z,
        instancingStreamSample.z))), (float3x4)g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.color0 = sum3 * (g_instancingStream.Load(value + (g_instancingParams.z << 2) + 4) * input.color0);

    return output;
}

technique standard
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_blendMode == 0) ? false : true;
            SrcBlend = (g_blendMode == 0 || g_blendMode == 3 || g_blendMode == 5) ? ONE : SRC_ALPHA;
            DestBlend = (g_blendMode == 1 || g_blendMode == 6) ? INV_SRC_ALPHA : ONE;
            BlendOp = (g_blendMode == 4) ? SUBTRACT : (g_blendMode == 5) ? REV_SUBTRACT : ADD;
            SrcBlendAlpha = (g_blendMode == 1 || g_blendMode == 2 || g_blendMode == 4) ? SRC_ALPHA : ONE;
            DestBlendAlpha = (g_blendMode == 1) ? INV_SRC_ALPHA : (g_blendMode == 6) ? ZERO : ONE;
            BlendOpAlpha = (g_blendMode == 4) ? SUBTRACT : (g_blendMode == 5) ? REV_SUBTRACT : ADD;
            DepthAccess = (g_zWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_zTestDisable) ? ALWAYS : GEQUAL;
            CullMode = (g_doubleSided) ? NONE : CCW;
            FillMode = (g_useWireframe) ? WIREFRAME : SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_isTextureArray);
    }
}

technique standard2D
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_blendMode == 0) ? false : true;
            SrcBlend = (g_blendMode == 0 || g_blendMode == 3 || g_blendMode == 5) ? ONE : SRC_ALPHA;
            DestBlend = (g_blendMode == 1 || g_blendMode == 6) ? INV_SRC_ALPHA : ONE;
            BlendOp = (g_blendMode == 4) ? SUBTRACT : (g_blendMode == 5) ? REV_SUBTRACT : ADD;
            SrcBlendAlpha = (g_blendMode == 1 || g_blendMode == 2 || g_blendMode == 4) ? SRC_ALPHA : ONE;
            DestBlendAlpha = (g_blendMode == 1) ? INV_SRC_ALPHA : (g_blendMode == 6) ? ZERO : ONE;
            BlendOpAlpha = (g_blendMode == 4) ? SUBTRACT : (g_blendMode == 5) ? REV_SUBTRACT : ADD;
            DepthAccess = (g_zWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_zTestDisable) ? ALWAYS : GEQUAL;
            CullMode = (g_doubleSided) ? NONE : CCW;
            FillMode = (g_useWireframe) ? WIREFRAME : SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1(g_isTextureArray);
    }
}

technique standardInstanced
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_blendMode == 0) ? false : true;
            SrcBlend = (g_blendMode == 0 || g_blendMode == 3 || g_blendMode == 5) ? ONE : SRC_ALPHA;
            DestBlend = (g_blendMode == 1 || g_blendMode == 6) ? INV_SRC_ALPHA : ONE;
            BlendOp = (g_blendMode == 4) ? SUBTRACT : (g_blendMode == 5) ? REV_SUBTRACT : ADD;
            SrcBlendAlpha = (g_blendMode == 1 || g_blendMode == 2 || g_blendMode == 4) ? SRC_ALPHA : ONE;
            DestBlendAlpha = (g_blendMode == 1) ? INV_SRC_ALPHA : (g_blendMode == 6) ? ZERO : ONE;
            BlendOpAlpha = (g_blendMode == 4) ? SUBTRACT : (g_blendMode == 5) ? REV_SUBTRACT : ADD;
            DepthAccess = (g_zWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_zTestDisable) ? ALWAYS : GEQUAL;
            CullMode = (g_doubleSided) ? NONE : CCW;
            FillMode = (g_useWireframe) ? WIREFRAME : SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry1(g_isTextureArray);
    }
}

