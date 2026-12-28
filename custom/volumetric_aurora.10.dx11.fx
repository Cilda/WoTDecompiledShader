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
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 layerParams < bool exposed = true; string xName = "Layer 1 Speed"; string yName = "Layer 2 Speed"; string zName = "Layer 1 Tile"; string wName = "Layer 2 Tile"; float4 xyRange = {-1, 1, 0, 2}; float4 zwRange = {1, 200, 0, 0}; string control = "Slider"; string groupName = "Volumetric Settings.Layer Params"; > = float4(0.016, 0.01, 30.0, 50.0);
float4 blendParams < bool exposed = true; string xName = "Layer 1 Strength"; string yName = "Layer 2 Strength"; string zName = "Mask Speed"; string wName = "Mask Tile"; float4 xyRange = {0, 1, 0, 2}; float4 zRange = {-1, 1, 0, 2}; float4 wRange = {1, 200, 0, 0}; string control = "Slider"; string groupName = "Volumetric Settings.Layer Params"; > = float4(0.5, 0.6, 0.1, 25.0);
float4 lines1Params < bool exposed = true; string xName = "Lines 1 Speed"; string yName = "Lines 1 Tile"; string zName = "Lines 1 Strength"; float4 xRange = {-1, 1, 0, 2}; float4 yRange = {1, 200, 0, 0}; float4 zRange = {0, 4, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Lines 1 Params"; > = float4(0.05, 120.0, 1.0, 0.0);
float4 lines2Params < bool exposed = true; string xName = "Lines 2 Speed"; string yName = "Lines 2 Tile"; string zName = "Lines 2 Strength"; float4 xRange = {-1, 1, 0, 2}; float4 yRange = {1, 200, 0, 0}; float4 zRange = {0, 4, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Lines 2 Params"; > = float4(0.1, 150.0, 1.5, 0.0);
float4 distortSpeedTile < bool exposed = true; string xyName = "Speed UV"; string zwName = "Tile UV"; string groupName = "Volumetric Settings.Distortion Map Params"; > = float4(-0.0075, 0.0075, 100.0, 0.8);
float4 distortStrength < bool exposed = true; string xyName = "Strength UV"; string zwName = "Lines Strength UV"; string groupName = "Volumetric Settings.Distortion Map Params"; > = float4(0.02, 0.05, 0.01, 0.01);
float4 bottomColorDeferred < bool exposed = true; string name = "Bottom Color"; string groupName = "Volumetric Settings.Color.Deferred"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(0.176, 1.0, 0.039, 0.0);
float4 topColorDeferred < bool exposed = true; string name = "Top Color"; string groupName = "Volumetric Settings.Color.Deferred"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(0.392, 0.0, 0.047, 0.0);
float4 gradientDeferred < bool exposed = true; string xName = "Gradient Min"; string yName = "Gradient Max"; string zName = "Gradient Speed"; float4 xyRange = {0, 10, 0, 1}; float4 zRange = {0, 4, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Color.Deferred"; > = float4(2.5, 3.5, 0.35, 0.0);
float colorMultDeferred < bool exposed = true; string name = "Deferred HDR Mult"; float4 range = {0, 10, 0, 1}; string control = "Slider"; string groupName = "Volumetric Settings.Color.Deferred"; > = 1.0;
float4 bottomColorForward < bool exposed = true; string name = "Bottom Color"; string groupName = "Volumetric Settings.Color.Forward"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(0.176, 1.0, 0.039, 0.0);
float4 topColorForward < bool exposed = true; string name = "Top Color"; string groupName = "Volumetric Settings.Color.Forward"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(0.392, 0.0, 0.047, 0.0);
float4 gradientForward < bool exposed = true; string xName = "Gradient Min"; string yName = "Gradient Max"; string zName = "Gradient Speed"; float4 xyRange = {0, 10, 0, 1}; float4 zRange = {0, 4, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Color.Forward"; > = float4(2.5, 3.5, 0.35, 0.0);
float colorMultForward < bool exposed = true; string name = "Forward LDR Mult"; float4 range = {0, 1, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Color.Forward"; > = 1.0;
float fresnelFalloff < bool exposed = true; string name = "Fresnel Falloff"; float4 range = {0, 1, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float softFactor < bool exposed = true; string name = "Soft Factor"; float4 range = {0, 1, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float discardThreshold < bool exposed = true; string name = "Discard Threshold"; float4 range = {0, 1, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Other"; > = 0.042;
float fadeInMinDistance < bool exposed = true; string name = "FadeIn Begin Distance"; string desc = "Nearest distance effect will start to become visible."; float4 range = {0, 1000, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Other"; > = 0.01;
float fadeInSegmentLength < bool exposed = true; string name = "FadeIn Segment Length"; string desc = "Nearest distance effect will be fully visible."; float4 range = {0.01, 100, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float fadeOutMinDistance < bool exposed = true; string name = "FadeOut Begin Distance"; string desc = "Farthest distance effect will start to become invisible."; float4 range = {0, 1000, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Other"; > = 900.0;
float fadeOutSegmentLength < bool exposed = true; string name = "FadeOut Segment Length"; string desc = "Farthest distance effect effect will be fully invisible."; float4 range = {0.01, 100, 0, 2}; string control = "Slider"; string groupName = "Volumetric Settings.Other"; > = 100.0;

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
selection bool g_enableDistortionForward < bool exposed = true; string name = "Use Distortion (Forward)"; string groupName = "Volumetric Settings.Distortion Map Params"; > = false : [true, false];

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
texture2D diffuseMap < bool exposed = true; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Textures"; >;
Texture2D distortionMap < bool exposed = true; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Textures"; >;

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
        MipLODBias = 0.0;
    };
};

sampler distortionSampler = sampler_state
{
    Texture = distortionMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float texcoord6 : TEXCOORD6;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_viewProjMat);
    float2 sum = input.texcoord0.x * layerParams.zw + layerParams.xy * g_time.x;
    float3 direction = normalize(g_cameraPos.xyz - transformed);
    uint value = input.normal0 >> 16u & 255u;
    float value1 = float(input.normal0 >> 8u & 255u);
    float3 transformed2 = mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value1 * 0.007874016 - 1.0,
        float(value) * 0.007874016 - 1.0), (float3x3)g_world);

    output.sv_position0 = transformed1;
    output.texcoord0 = input.texcoord0;
    output.texcoord6 = transformed1.w;
    output.texcoord1 = float4(sum.x, input.texcoord0.y, input.texcoord0.x * lines1Params.y, g_time.x * lines1Params.x
        + input.texcoord0.y);
    output.texcoord2 = float4(sum.y, input.texcoord0.y, input.texcoord0.x * lines2Params.y, g_time.x * lines2Params.x
        + input.texcoord0.y);
    output.texcoord3 = float4(input.texcoord0.x * blendParams.w + blendParams.z * g_time.x, input.texcoord0.y,
        input.texcoord0 * distortSpeedTile.zw + distortSpeedTile.xy * g_time.x);
    output.texcoord4 = float4(input.color0.xyz * colorMultDeferred,
        (1.0 - pow(1.0 - abs(dot(direction, normalize(transformed2))), fresnelFalloff)) * input.color0.w);
    output.texcoord5 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableDistortionForward)
{
    PS_OUTPUT output;
    float sum = input.texcoord6 - fadeInMinDistance;
    float product = (1.0 - saturate((input.texcoord6 - fadeOutMinDistance) / fadeOutSegmentLength))
        * saturate(sum / fadeInSegmentLength);
    float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler,
        float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0));
    float product1 = product
        * (saturate(1.0 / max(softFactor, 0.0001) * (hierarchicalZMapSample.x * g_farNearPlane.x - input.texcoord6))
        * input.texcoord4.w);

    if (product1 < discardThreshold)
    {
        discard;
    }

    float2 sum1 = tex2D(distortionSampler, input.texcoord3.zw).xy * 2.0 - 1.0;
    float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord1.xy - sum1 * distortStrength.xy);
    float4 diffuseMapSample1 = tex2D(diffuseSampler, sum1 * distortStrength.xy + input.texcoord2.xy);

    if (diffuseMapSample.y + diffuseMapSample1.z < discardThreshold)
    {
        discard;
    }

    float sum2 = 1.0 - input.texcoord0.y;
    float product2 = gradientDeferred.z * g_time.x;
    float4 distortionMapSample = tex2D(distortionSampler, input.texcoord3.xy);
    float4 diffuseMapSample2 = tex2D(diffuseSampler, sum1 * distortStrength.xy * distortStrength.zw
        + input.texcoord1.zw);
    float2 blended = lerp(blendParams.xy,
        lerp(diffuseMapSample2.w * lines1Params.z + tex2D(diffuseSampler, input.texcoord2.zw).w * lines2Params.z, 1.0,
        blendParams.xy), distortionMapSample.z);
    float product3 = blended.y * diffuseMapSample1.z;
    float sum3 = discardThreshold * 0.5 + (product1 * (diffuseMapSample.y * blended.x + product3) - discardThreshold)
        * (1.0 - discardThreshold * 0.5) / (1.0 - discardThreshold);

    output.sv_target0 = float4(sum3
        * (lerp(bottomColorDeferred.xyz, topColorDeferred.xyz,
        saturate(lerp(gradientDeferred.x, gradientDeferred.y, sin(product2)) * sum2)) * input.texcoord4.xyz), sum3);

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = (srcBlend < 6) ? (srcBlend < 3) ? (srcBlend < 2) ? ZERO : ONE : (srcBlend < 4) ? SRC_COLOR : (srcBlend < 5) ? INV_SRC_COLOR : SRC_ALPHA : (srcBlend < 9) ? (srcBlend < 7) ? INV_SRC_ALPHA : (srcBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (srcBlend < 10) ? DEST_COLOR : (srcBlend < 11) ? INV_DEST_COLOR : SRC_ALPHA_SAT;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = (srcBlend < 6) ? (srcBlend < 3) ? (srcBlend < 2) ? ZERO : ONE : (srcBlend < 4) ? SRC_ALPHA : (srcBlend < 5) ? INV_SRC_ALPHA : SRC_ALPHA : (srcBlend < 9) ? (srcBlend < 7) ? INV_SRC_ALPHA : (srcBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (srcBlend < 10) ? DEST_ALPHA : (srcBlend < 11) ? INV_DEST_ALPHA : SRC_ALPHA_SAT;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_enableDistortionForward);
    }
}

