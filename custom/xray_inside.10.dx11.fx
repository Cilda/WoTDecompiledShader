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
float g_spawnStage < bool exposed = true; string Name = "Stage"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; string GroupName = "Spawn settings"; > = 1.0;
float g_spawnPeakTime < bool exposed = true; string Name = "Peak time"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; string GroupName = "Spawn settings"; > = 0.5;
float g_spawnExpandingTime < bool exposed = true; string Name = "Expanding time"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; string GroupName = "Spawn settings"; > = 0.25;
float g_expandingValue < bool exposed = true; string Name = "Expanding value"; string GroupName = "Spawn settings"; > = 1.0;
float4 g_spawnTextureTransform < bool exposed = true; string xyName = "Spawn texture tiling"; string groupName = "Spawn settings"; > = float4(16.0, 16.0, 0.0, 0.0);
float4 g_spawnHotHDRColor < bool exposed = true; string xyzName = "Hot HDR color"; string xyzControl = "ColorPicker"; string GroupName = "Spawn settings"; > = float4(1.0, 0.85, 0.38, 1.0);
float g_spawnHotHDRBrightness < bool exposed = true; string Name = "Hot HDR brightness"; string GroupName = "Spawn settings"; > = 10.0;
float4 g_spawnForwardColor < bool exposed = true; string xyzName = "Forward color"; string xyzControl = "ColorPicker"; string GroupName = "Spawn settings"; > = float4(0.94, 0.37, 0.05, 1.0);
float g_spawnForwardBrightness < bool exposed = true; string Name = "Forward brightness"; string GroupName = "Spawn settings"; > = 2.0;
float4 g_spawnCoolHDRColor < bool exposed = true; string xyzName = "Cool HDR color"; string xyzControl = "ColorPicker"; string GroupName = "Spawn settings"; > = float4(1.0, 0.85, 0.38, 1.0);
float g_spawnCoolHDRBrightness < bool exposed = true; string Name = "Cool HDR brightness"; string GroupName = "Spawn settings"; > = 4.0;
float g_spawnCoolingNoiseFactor < bool exposed = true; string Name = "Cooling noise factor"; string GroupName = "Spawn settings"; > = 0.7;
float4 g_coolingTextureTransform < bool exposed = true; string xyName = "Cooling texture tiling"; string groupName = "Spawn settings"; > = float4(4.0, 4.0, 0.0, 0.0);
float g_transitionStage < bool exposed = true; string Name = "Stage"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; string GroupName = "Transition settings"; >;
float g_transitionEffectRadius < bool exposed = true; string Name = "Effect radius"; string GroupName = "Transition settings"; > = 10.0;
float4 g_transitionCenter < bool exposed = true; string xyzName = "Center"; string GroupName = "Transition settings"; >;
float4 g_transitionLineParams < bool exposed = true; string xName = "Width"; string yName = "Roughness"; string GroupName = "Transition settings.Burning line"; > = float4(0.05, 3.0, 0.0, 0.0);
float4 g_transitionLineColor < bool exposed = true; string xyzName = "Color"; string xyzControl = "ColorPicker"; string GroupName = "Transition settings.Burning line"; > = float4(1.0, 1.0, 1.0, 1.0);
float g_transitionLineBrightness < bool exposed = true; string Name = "Brightness"; string GroupName = "Transition settings.Burning line"; > = 2.0;
float4 g_lightMultipliersPacked < bool exposed = true; string xName = "HDR multiplier"; string xDesc = "The glow multiplier on deferred pipeline"; string xGroupName = "Color setings"; string yName = "Forward multiplier"; string yDesc = "The glow multiplier on forward pipeline"; string yGroupName = "Color setings"; > = float4(0.05, 0.3, 0.0, 0.0);
float4 g_glowColor < bool exposed = true; string name = "Color"; string groupName = "Color setings"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_freshnelParamsPacked < bool exposed = true; string xName = "HDR value"; string yName = "HDR exponent"; float4 yRange = {1, 100, 0.01, 2}; string yControl = "Slider"; string zName = "Forward value"; string wName = "Forward exponent"; float4 wRange = {1, 100, 0.01, 2}; string wControl = "Slider"; string xyzwGroupName = "Color setings.Freshnel"; > = float4(3.0, 10.0, 1.0, 2.0);
float g_glowFalloff < bool exposed = true; string name = "Falloff"; string groupName = "Color setings"; > = 4.0;
float g_pervading < bool exposed = true; string name = "Pervading"; string groupName = "Color setings.Pervading"; > = 0.02;
float g_pervadingFalloff < bool exposed = true; string name = "Pervading falloff"; string groupName = "Color setings.Pervading"; > = 2.0;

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
texture2D g_spawnNoiseTexture < bool exposed = true; string name = "Spawn texture"; string groupName = "Spawn settings"; >;

sampler g_spawnNoiseTextureSampler = sampler_state
{
    Texture = g_spawnNoiseTexture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float texcoord3 : TEXCOORD3;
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

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float value1, value5, value, value2;
    float2 value4;
    float3 transformed;
    float4 value3;

    if (0.0 < g_transitionStage)
    {
        if (g_spawnStage < 0.99)
        {
            float sum = 1.0 - min(g_spawnStage / g_spawnExpandingTime, 1.0);
            float product = sum * (sum * sum) * g_expandingValue;

            value1 = product * (float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0) + input.position0.y;
            value = product * (float(input.normal0 & 255u) * 0.007874016 - 1.0) + input.position0.x;
            value2 = product * (float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0) + input.position0.z;
        }
        else
        {
            value1 = input.position0.y;
            value = input.position0.x;
            value2 = input.position0.z;
        }

        transformed = mul(float4(float3(value, value1, value2), 1.0), g_world).xyz;

        float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum3 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;

        value3 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
        value5 = pow(1.0 - abs(dot(normalize(g_cameraPos.xyz - transformed),
            normalize(mul(float3(sum1, sum2, sum3), (float3x3)g_world)))), g_freshnelParamsPacked.y);
        value4 = input.texcoord0;
    }
    else
    {
        value3 = float4(-10.0, 0.0, 0.0, 1.0);
        value1 = 0.0;
        transformed = 0.0;
        value5 = 0.0;
        value4 = 0.0;
        value = 0.0;
        value2 = 0.0;
    }

    output.sv_position0 = value3;
    output.texcoord0 = float3(value, value1, value2);
    output.texcoord1 = transformed;
    output.texcoord2 = value4;
    output.texcoord3 = value5;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float sum;

    if (g_transitionStage < 0.99)
    {
        sum = g_transitionLineParams.x
            - (length(input.texcoord0 - g_transitionCenter.xyz) - (g_transitionStage * 1.1 - 0.1)
            * g_transitionEffectRadius);

        if (0.0 >= sum)
        {
            discard;
        }
    }
    else
    {
        sum = g_transitionEffectRadius;
    }

    float ratio = g_spawnStage / g_spawnPeakTime;

    if (ratio < tex2Dlod(g_spawnNoiseTextureSampler, float4(input.texcoord2 * g_spawnTextureTransform.xy, 0.0, 0.0)).x)
    {
        discard;
    }

    float sum1 = g_freshnelParamsPacked.x * input.texcoord3 + g_lightMultipliersPacked.x;
    float sum2 = g_time.x * 0.7 + (input.texcoord1.z + input.texcoord1.x) * 0.3;
    float product = sum2 * 1.7;
    float3 product1 = (sin(product) * 0.3 * sin(sum2 * 0.79 + 0.13287) + 0.9) * sum1 * g_glowColor.xyz;
    float3 sum3 = input.texcoord1 - g_world[3].xyz;
    float3 product2 = (2.0 - min(max((dot(g_cameraDir, sum3) + g_glowFalloff) / g_glowFalloff, 0.0), 2.0)) * product1;
    float sum4 = 1.0 - max(g_spawnStage - g_spawnPeakTime, 0.0) / (1.0 - g_spawnPeakTime);
    float factor = saturate((1.0 - sum4)
        * (1.0 / tex2Dlod(g_spawnNoiseTextureSampler,
        float4(input.texcoord2 * g_coolingTextureTransform.xy, 0.0, 0.0)).x));
    float product3 = (1.0 - g_spawnCoolingNoiseFactor * (factor * factor * (3.0 - factor * 2.0))) * sum4;
    float3 blended = lerp(g_spawnCoolHDRColor.xyz * g_spawnCoolHDRBrightness, g_spawnHotHDRBrightness
        * g_spawnHotHDRColor.xyz, product3);
    float value = min(ratio, 1.0);
    float product4 = value * value;

    output.sv_target0 = float4(pow(max(1.0 - sum / g_transitionLineParams.x, 0.0), g_transitionLineParams.y)
        * g_transitionLineBrightness * g_transitionLineColor.xyz + lerp(product2, blended * product4, product3), 1.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;

    if (g_transitionStage < 0.99)
    {
        if (0.0 >= -(length(input.texcoord0 - g_transitionCenter.xyz) - (g_transitionStage * 1.1 - 0.1)
            * g_transitionEffectRadius))
        {
            discard;
        }
    }

    float sum = g_freshnelParamsPacked.x * input.texcoord3 + g_lightMultipliersPacked.x;
    float sum1 = g_time.x * 0.7 + (input.texcoord1.z + input.texcoord1.x) * 0.3;
    float product = sin(sum1 * 1.7) * 0.3;
    float3 product1 = (product * sin(sum1 * 0.79 + 0.13287) + 0.9) * sum * g_glowColor.xyz * g_pervading * g_spawnStage;
    float3 sum2 = input.texcoord1 - g_world[3].xyz;

    output.sv_target0 = float4((2.0
        - min(max((dot(g_cameraDir, sum2) + g_pervadingFalloff) / g_pervadingFalloff, 0.0), 2.0)) * product1, 1.0);

    return output;
}

technique BackTechnique < int renderType = 0; int channelType = 1; int layer = 2; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            StencilRef = 7;
            StencilMask = 0;
            StencilWriteMask = 7;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique GlowTechnique2 < int renderType = 0; int channelType = 1; int layer = 3; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 7;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

