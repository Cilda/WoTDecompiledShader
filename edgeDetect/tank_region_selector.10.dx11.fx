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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
float4 g_transformParams;
float4 g_transformTextureDRRParams;
float4 g_rotationTextureDRRParams;
bool g_useNMCamoTexture < bool exposed = true; string name = "Use Normal camouflage texture"; string groupName = "Repaint Settings.Camouflage Normal"; >;
float g_repaintDetailFactor < bool exposed = true; string name = "Detail application factor"; string groupName = "Repaint Settings.Micro Detail Integration"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
bool g_useNewWear < bool exposed = true; string Name = "Use new wear"; string GroupName = "Repaint Settings"; >;
float4 g_baseColor < bool exposed = true; string name = "Base tank nation color"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 0.0);
float4 g_repaintColor1 < bool exposed = true; string name = "Repaint color 1"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_repaintColor2 < bool exposed = true; string name = "Repaint color 2"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_repaintColor3 < bool exposed = true; string name = "Repaint color 3"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_repaintMetallic < bool exposed = true; string name = "Repaint metallic"; string desc = "x - region1, y - region2, z - region3, w - repaint strength (UI TODO)"; string groupName = "Repaint Settings"; > = float4(0.23, 0.23, 0.23, 0.0);
float4 g_repaintGloss < bool exposed = true; string name = "Repaint gloss"; string desc = "x - region1, y - region2, z - region3, w - repaint fading (UI TODO)"; string groupName = "Repaint Settings"; > = float4(0.509, 0.509, 0.509, 0.0);
float4 camoEmissionParams < bool exposed = true; string xName = "Emission Deferred Power"; string yName = "Emission Forward Power"; string groupName = "Repaint Settings.Emission Settings"; string control = "Slider"; float4 xyRange = {0, 10, 0.1, 2}; > = float4(1.0, 1.0, 0.0, 1.0);
float4 g_cursorPos;
float4 g_selectedRegion;
float4 g_highlightedRegion;
float4 g_stripeColor;
float4 g_blurColor;
float4 g_selectedEdgeColor;
float g_opacityMultiplier;
float4 g_highlightedRegions1;
float4 g_highlightedRegions2;
int g_partIndex;
int g_numParts;
int g_alphaReference;
bool g_useNormalPackDXT1;
float4x4 g_worldMatrix : World;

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
selection int g_selectionMode = 0 : [0, 1, 2, 3];
selection bool g_depthOnly = false : [false, true];
selection bool g_usePreciseEdge = false : [false, true];
selection bool g_doubleSided = false : [false, true];
selection uint g_debugColorIdMode = 0 : [0, 1, 2];
selection int g_edgeDetectMode = 0 : [0, 1];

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
Texture2D g_transformTexture;
Texture2D g_rotationTexture;
Texture2DArray g_textureAtlasBC1;
Texture2DArray g_textureAtlasBC3;
Texture2DArray g_textureAtlasBC7;
Texture2DArray g_textureAtlasRGBA8;
Texture2D g_detailTexture;
Texture2D colorIdMap < bool exposed = true; string name = "Color Id Map"; string groupName = "Repaint Settings"; >;
Texture2D exclusionMap < bool exposed = true; string name = "Exclusion Map"; >;
Texture2D camoEmissionMap < bool exposed = true; string name = "Emission Map"; string groupName = "Repaint Settings.Emission Settings"; >;
Texture2D g_colorIdMap;
Texture2D g_metallicGlossMap;
Texture2D g_normalMap;
Texture2D g_blurredMask;

sampler g_blurredMaskSampler = sampler_state
{
    Texture = g_blurredMask;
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

sampler g_colorIdMapSampler = sampler_state
{
    Texture = g_colorIdMap;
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

sampler g_metallicGlossMapSampler = sampler_state
{
    Texture = g_metallicGlossMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_normalMapSampler = sampler_state
{
    Texture = g_normalMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_rotationSampler = sampler_state
{
    Texture = g_rotationTexture;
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

sampler g_transformSampler = sampler_state
{
    Texture = g_transformTexture;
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
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord7 : TEXCOORD7;
    float3 texcoord8 : TEXCOORD8;
    float3 texcoord9 : TEXCOORD9;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int SelectionMode)
{
    PS_OUTPUT output;
    if (SelectionMode == 0)
    {
        float4 colorIdMapSample = tex2Dlod(g_colorIdMapSampler,
            float4(min(1.0 - g_DRRParams.zw, input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));
        if (0.007843138 < abs(g_selectedRegion.x - colorIdMapSample.x))
        {
            discard;
        }
        if (colorIdMapSample.w < 0.003921569)
        {
            discard;
        }
        output.sv_target0 = float4(0.0, 0.0, 0.0, 1.0);
    }
    else if (SelectionMode == 1)
    {
        float4 colorIdMapSample = tex2Dlod(g_colorIdMapSampler,
            float4(min(1.0 - g_DRRParams.zw, input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));
        if (0.007843138 < abs(g_selectedRegion.x - colorIdMapSample.x))
        {
            discard;
        }
        if (colorIdMapSample.w < 0.003921569)
        {
            discard;
        }
        output.sv_target0 = float4(0.0, 0.0, 0.0, 1.0);
    }
    else if (SelectionMode == 2)
    {
        float4 colorIdMapSample = tex2Dlod(g_colorIdMapSampler,
            float4(min(1.0 - g_DRRParams.zw, input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));
        if (0.007843138 < abs(0.007843138 - colorIdMapSample.x))
        {
            discard;
        }
        if (colorIdMapSample.w < 0.003921569)
        {
            discard;
        }
        output.sv_target0 = float4(0.0, 0.0, 0.0, 1.0);
    }
    else
    {
        float4 colorIdMapSample = tex2Dlod(g_colorIdMapSampler,
            float4(min(1.0 - g_DRRParams.zw, input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));
        if (0.007843138 < abs(g_selectedRegion.x - colorIdMapSample.x))
        {
            discard;
        }
        if (colorIdMapSample.w < 0.003921569)
        {
            discard;
        }
        output.sv_target0 = float4(0.0, 0.0, 0.0, 1.0);
    }
    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform uint DebugColorIdMode, uniform int EdgeDetectMode)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - g_DRRParams.zw;
    float4 colorIdMapSample = tex2Dlod(g_colorIdMapSampler,
        float4(min(sum, input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));
    if (colorIdMapSample.w < 0.003921569)
    {
        discard;
    }
    if (DebugColorIdMode == 0)
    {
        bool condition1;
        bool4 condition;
        if (EdgeDetectMode == 1)
        {
            condition = g_highlightedRegions1 < 0.003921569
                || 0.007843138 < abs(g_highlightedRegions1 - colorIdMapSample.x);
            condition1 = condition.y && condition.x;
        }
        float3 product = min(sum.xyy, g_screen.zww * float3(-2.0, -1.0, 0.0) + input.texcoord1.xyy) * g_DRRParams.xyy;
        float4 colorIdMapSample1 = tex2Dlod(g_colorIdMapSampler, float4(product.xy, 0.0, 0.0));
        float sum1 = colorIdMapSample.x - colorIdMapSample1.x;
        float4 colorIdMapSample2 = tex2Dlod(g_colorIdMapSampler, float4(product.xz, 0.0, 0.0));
        float sum2 = colorIdMapSample.x - colorIdMapSample2.x;
        float product1 = min(sum.y, g_screen.w + input.texcoord1.y) * g_DRRParams.y;
        float product2 = min(sum.y, g_screen.w * 2.0 + input.texcoord1.y) * g_DRRParams.y;
        float4 colorIdMapSample3 = tex2Dlod(g_colorIdMapSampler, float4(float2(product.x, product1), 0.0, 0.0));
        float sum4 = colorIdMapSample.x - colorIdMapSample3.x;
        float4 colorIdMapSample4 = tex2Dlod(g_colorIdMapSampler, float4(float2(product.x, product2), 0.0, 0.0));
        float sum5 = colorIdMapSample.x - colorIdMapSample4.x;
        float2 product3 = min(sum, g_screen.zw * float2(-1.0, -2.0) + input.texcoord1) * g_DRRParams.xy;
        float4 colorIdMapSample5 = tex2Dlod(g_colorIdMapSampler, float4(product3, 0.0, 0.0));
        float sum6 = colorIdMapSample.x - colorIdMapSample5.x;
        float4 colorIdMapSample6 = tex2Dlod(g_colorIdMapSampler, float4(float2(product3.x, product.z), 0.0, 0.0));
        float sum7 = colorIdMapSample.x - colorIdMapSample6.x;
        float4 colorIdMapSample7 = tex2Dlod(g_colorIdMapSampler, float4(float2(product3.x, product1), 0.0, 0.0));
        float sum8 = colorIdMapSample.x - colorIdMapSample7.x;
        float4 colorIdMapSample8 = tex2Dlod(g_colorIdMapSampler, float4(float2(product3.x, product2), 0.0, 0.0));
        float sum9 = colorIdMapSample.x - colorIdMapSample8.x;
        float product4 = min(sum.x, g_screen.z * 0.0 + input.texcoord1.x) * g_DRRParams.x;
        float4 colorIdMapSample9 = tex2Dlod(g_colorIdMapSampler, float4(float2(product4, product3.y), 0.0, 0.0));
        float sum10 = colorIdMapSample.x - colorIdMapSample9.x;
        float4 colorIdMapSample10 = tex2Dlod(g_colorIdMapSampler, float4(float2(product4, product.y), 0.0, 0.0));
        float sum11 = colorIdMapSample.x - colorIdMapSample10.x;
        float4 colorIdMapSample11 = tex2Dlod(g_colorIdMapSampler, float4(float2(product4, product1), 0.0, 0.0));
        float sum12 = colorIdMapSample.x - colorIdMapSample11.x;
        float4 colorIdMapSample12 = tex2Dlod(g_colorIdMapSampler, float4(float2(product4, product2), 0.0, 0.0));
        float sum14 = colorIdMapSample.x - colorIdMapSample12.x;
        float product5 = min(sum.x, g_screen.z + input.texcoord1.x) * g_DRRParams.x;
        float4 colorIdMapSample13 = tex2Dlod(g_colorIdMapSampler, float4(float2(product5, product3.y), 0.0, 0.0));
        float sum15 = colorIdMapSample.x - colorIdMapSample13.x;
        float4 colorIdMapSample14 = tex2Dlod(g_colorIdMapSampler, float4(float2(product5, product.y), 0.0, 0.0));
        float sum16 = colorIdMapSample.x - colorIdMapSample14.x;
        float4 colorIdMapSample15 = tex2Dlod(g_colorIdMapSampler, float4(float2(product5, product.z), 0.0, 0.0));
        float sum17 = colorIdMapSample.x - colorIdMapSample15.x;
        float4 colorIdMapSample16 = tex2Dlod(g_colorIdMapSampler, float4(float2(product5, product2), 0.0, 0.0));
        float sum19 = colorIdMapSample.x - colorIdMapSample16.x;
        float product6 = min(sum.x, g_screen.z * 2.0 + input.texcoord1.x) * g_DRRParams.x;
        float4 colorIdMapSample17 = tex2Dlod(g_colorIdMapSampler, float4(float2(product6, product3.y), 0.0, 0.0));
        float sum20 = colorIdMapSample.x - colorIdMapSample17.x;
        float4 colorIdMapSample18 = tex2Dlod(g_colorIdMapSampler, float4(float2(product6, product.y), 0.0, 0.0));
        float sum22 = colorIdMapSample.x - colorIdMapSample18.x;
        float4 colorIdMapSample19 = tex2Dlod(g_colorIdMapSampler, float4(float2(product6, product.z), 0.0, 0.0));
        float sum23 = colorIdMapSample.x - colorIdMapSample19.x;
        float4 colorIdMapSample20 = tex2Dlod(g_colorIdMapSampler, float4(float2(product6, product1), 0.0, 0.0));
        float sum24 = colorIdMapSample.x - colorIdMapSample20.x;
        float value, value1;
        if (EdgeDetectMode == 0)
        {
            if (0.003921569 < abs(tex2Dlod(g_colorIdMapSampler,
                float4(min(sum, g_cursorPos.xy) * g_DRRParams.xy, 0.0, 0.0)).x - colorIdMapSample.x))
            {
                discard;
            }
            value = abs(g_selectedRegion.x - colorIdMapSample.x) < 0.003921569 ? 0.075 : 0.2;
            float sum3 = abs(sum2) + abs(sum1);
            value1 = abs(sum10) + (abs(sum9)
                + (abs(sum8) + (abs(sum7) + (abs(sum6) + (abs(sum5) + (abs(sum4) + sum3))))));
        }
        else
        {
            value1 = abs(sum8) + abs(sum7);
        }
        float sum13 = abs(sum12) + (abs(sum11) + value1);
        if (EdgeDetectMode == 0)
        {
            sum13 = abs(sum15) + (abs(sum14) + sum13);
        }
        float sum18 = abs(sum17) + (abs(sum16) + sum13);
        bool condition16;
        float value2;
        if (EdgeDetectMode == 1)
        {
            if ((0.007843138 < abs(g_highlightedRegions2.x - colorIdMapSample.x)
                || g_highlightedRegions2.x < 0.003921569) && condition.w && condition.z && condition1)
            {
                discard;
            }
            bool condition2 = 0.00001 < abs(sum1) && 0.00001 < colorIdMapSample1.x || 0.00001 < colorIdMapSample2.x
                && 0.00001 < abs(sum2);
            bool condition3 = 0.00001 < abs(sum4);
            bool condition4 = condition2 || condition3 && 0.00001 < colorIdMapSample3.x
                || 0.00001 < colorIdMapSample4.x && 0.00001 < abs(sum5);
            bool condition5 = 0.00001 < abs(sum6);
            bool condition6 = 0.00001 < colorIdMapSample6.x && 0.00001 < abs(sum7) || condition4
                || 0.00001 < colorIdMapSample5.x && condition5;
            bool condition7 = 0.00001 < colorIdMapSample7.x;
            bool condition8 = condition7 && 0.00001 < abs(sum8) || condition6 || 0.00001 < abs(sum9)
                && 0.00001 < colorIdMapSample8.x;
            bool condition9 = 0.00001 < abs(sum10);
            bool condition10 = condition8 || 0.00001 < colorIdMapSample9.x && condition9
                || 0.00001 < colorIdMapSample10.x && 0.00001 < abs(sum11);
            bool condition11 = 0.00001 < colorIdMapSample11.x;
            bool condition12 = condition10 || condition11 && 0.00001 < abs(sum12) || 0.00001 < colorIdMapSample12.x
                && 0.00001 < abs(sum14);
            bool condition13 = 0.00001 < abs(sum15);
            bool condition14 = condition12 || 0.00001 < colorIdMapSample13.x && condition13
                || 0.00001 < colorIdMapSample14.x && 0.00001 < abs(sum16);
            bool condition15 = 0.00001 < colorIdMapSample15.x;
            condition16 = 0.00001 < sum18;
            bool condition17 = condition14 || condition15 && 0.00001 < abs(sum17) || 0.00001 < abs(sum19)
                && 0.00001 < colorIdMapSample16.x;
            bool condition18 = 0.00001 < abs(sum20);
            bool condition19 = condition17 || 0.00001 < colorIdMapSample17.x && condition18
                || 0.00001 < colorIdMapSample18.x && 0.00001 < abs(sum22);
            bool condition20 = 0.00001 < abs(sum23);
            if (0.00001 < abs(sum24) && 0.00001 < colorIdMapSample20.x || condition20 && 0.00001 < colorIdMapSample19.x
                || condition19)
            {
                float sum25 = abs(sum8) + (abs(sum7)
                    + (abs(sum6) + (abs(sum5) + (abs(sum4) + (abs(sum1) + abs(sum2))))));
                float sum26 = abs(sum16)
                    + (abs(sum15) + (abs(sum14) + (abs(sum12) + (abs(sum11) + (abs(sum10) + (abs(sum9) + sum25))))));
                bool condition21 = 0.00001 < abs(sum24)
                    + (abs(sum23) + (abs(sum22) + (abs(sum20) + (abs(sum19) + (abs(sum17) + sum26)))));
                bool condition22 = !condition16 && condition21;
                if ((condition21 || condition16) && !condition22)
                {
                    discard;
                }
                condition16 = condition16 || condition22;
            }
        }
        else
        {
            float sum21 = abs(sum20) + (abs(sum19) + sum18);
            value2 = min(max(value, 0.00001 < abs(sum24) + (abs(sum23) + (abs(sum22) + sum21)) ? 1.0 : 0.0), 0.6);
        }
        if (EdgeDetectMode == 1)
        {
            value2 = condition16 ? 0.6 : 0.15;
        }
        output.sv_target0 = float4(g_stripeColor.xyz, value2 * g_opacityMultiplier);
    }
    else
    {
        output.sv_target0 = float4(colorIdMapSample.x.xxx, 1.0);
    }
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;
    output.sv_target0 = tex2Dlod(g_colorIdMapSampler,
        float4(min(1.0 - g_DRRParams.zw, g_cursorPos.xy) * g_DRRParams.xy, 0.0, 0.0)).x;
    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    output.sv_position0 = mul(float4(input.position0.w * g_worldMatrix[3].xyz
        + mul(input.position0.xyz, (float3x3)g_worldMatrix), 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input, uniform uint DebugColorIdMode, uniform bool DepthOnly,
    uniform int SelectionMode, uniform bool UsePreciseEdge)
{
    PS_OUTPUT output;
    bool condition1;
    float value1;
    float3 value;
    float4 colorIdMapSample, sum;
    if (DebugColorIdMode == 0 && !DepthOnly || DebugColorIdMode == 1)
    {
        colorIdMapSample = tex2Dlod(g_colorIdMapSampler, float4(input.texcoord0, 0.0, 0.0));
        if (DebugColorIdMode == 0)
        {
            sum = colorIdMapSample.x + float4(-0.0, -0.2509804, -0.5019608, -0.7529412);
            bool3 condition = abs(sum.x) < abs(sum.yzw);
            condition1 = condition.z && condition.y && condition.x;
            if (SelectionMode == 1 || SelectionMode == 2)
            {
                if (!condition1)
                {
                    bool3 condition2 = abs(sum.y) < abs(sum.xzw);
                    if (!(condition2.z && condition2.y && condition2.x))
                    {
                        bool3 condition3 = abs(sum.z) < abs(sum.xyw);
                        if (!(condition3.z && condition3.y && condition3.x))
                        {
                            value1 = 0.0;
                            value = 0.0;
                        }
                        else
                        {
                            value1 = 1.0;
                            if (SelectionMode == 1)
                            {
                                value = float(g_partIndex) / float(g_numParts) * 0.99215686 + 0.007843138;
                            }
                            else
                            {
                                value = 0.007843138;
                            }
                        }
                    }
                    else
                    {
                        value1 = 1.0;
                        if (SelectionMode == 1)
                        {
                            value = float(g_partIndex) / float(g_numParts) * 0.99215686 + 0.007843138;
                        }
                        else
                        {
                            value = 0.007843138;
                        }
                    }
                }
                else
                {
                    value1 = 1.0;
                    if (SelectionMode == 1)
                    {
                        value = float(g_partIndex) / float(g_numParts) * 0.99215686 + 0.007843138;
                    }
                    else
                    {
                        value = 0.007843138;
                    }
                }
            }
        }
    }
    if (UsePreciseEdge)
    {
        float4 normalMapSample = tex2D(g_normalMapSampler, input.texcoord0);
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(g_alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }
    float value5;
    if (DebugColorIdMode == 0)
    {
        if (!DepthOnly)
        {
            if (SelectionMode == 0 || SelectionMode == 3)
            {
                float3 value4;
                if (condition1)
                {
                    bool condition4;
                    if (SelectionMode == 0)
                    {
                        condition4 = false;
                    }
                    else
                    {
                        condition4 = false && 0.0 >= 0.49215686;
                    }
                    value5 = 1.0;
                    value4 = (asfloat(condition4 ? -1 : 0) + float(g_partIndex)) / float(g_numParts) * 0.99215686
                        + 0.007843138;
                }
                else
                {
                    bool3 condition5 = abs(sum.y) < abs(sum.xzw);
                    if (condition5.z && condition5.y && condition5.x)
                    {
                        float value2;
                        if (SelectionMode == 0)
                        {
                            value2 = 0.2509804;
                        }
                        else
                        {
                            value2 = 0.2509804 >= 0.49215686 ? 0.2509804 : 0.0;
                        }
                        value5 = 1.0;
                        value4 = (value2 + float(g_partIndex)) / float(g_numParts) * 0.99215686 + 0.007843138;
                    }
                    else
                    {
                        bool3 condition6 = abs(sum.z) < abs(sum.xyw);
                        if (!(condition6.z && condition6.y && condition6.x))
                        {
                            value5 = 0.0;
                            value4 = 0.0;
                        }
                        else
                        {
                            float value3;
                            if (SelectionMode == 0)
                            {
                                value3 = 0.5019608;
                            }
                            else
                            {
                                value3 = 0.5019608 >= 0.49215686 ? 0.5019608 : 0.0;
                            }
                            value5 = 1.0;
                            value4 = (value3 + float(g_partIndex)) / float(g_numParts) * 0.99215686 + 0.007843138;
                        }
                    }
                }
                output.sv_target0.xyz = value4;
            }
            else
            {
                output.sv_target0.xyz = value;
            }
        }
    }
    else if (DebugColorIdMode == 1)
    {
        output.sv_target0.xyz = colorIdMapSample.x;
    }
    else
    {
        output.sv_target0.xyz = tex2D(g_metallicGlossMapSampler, input.texcoord0).z;
    }
    if (DebugColorIdMode == 0)
    {
        if (DepthOnly)
        {
            output.sv_target0.xyz = 0.0;
            output.sv_target0.w = 0.0;
        }
        else if (SelectionMode == 0 || SelectionMode == 3)
        {
            output.sv_target0.w = value5;
        }
        else
        {
            output.sv_target0.w = value1;
        }
    }
    else
    {
        output.sv_target0.w = 1.0;
    }
    return output;
}

VS_OUTPUT_1 fxo_entry6(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float sum = dot(g_world[value.x], input.position0) * input.blendweight0.x + dot(g_world[value.y], input.position0)
        * input.blendweight0.y;
    float sum1 = dot(g_world[value1.x], input.position0) * input.blendweight0.x
        + dot(g_world[value1.z], input.position0) * input.blendweight0.y;
    float sum2 = dot(g_world[value1.y], input.position0) * input.blendweight0.x
        + dot(g_world[value1.w], input.position0) * input.blendweight0.y;
    float sum3 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int2 value2 = value.z + int2(1, 2);
    output.sv_position0 = mul(float4(float3(dot(g_world[value.z], input.position0) * sum3 + sum,
        dot(g_world[value2.x], input.position0) * sum3 + sum1, dot(g_world[value2.y], input.position0) * sum3 + sum2),
        1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    return output;
}

VS_OUTPUT_1 fxo_entry7(VS_INPUT_2 input)
{
    VS_OUTPUT_1 output;
    float4 sum = g_worldMatrix[0].w * g_viewProjMat[3]
        + (g_worldMatrix[0].z * g_viewProjMat[2]
        + (g_worldMatrix[0].x * g_viewProjMat[0] + g_worldMatrix[0].y * g_viewProjMat[1]));
    float4 product = g_worldMatrix[1].y * g_viewProjMat[1];
    float2 product1 = g_transformParams.xy * 0.5;
    float sum1 = product1.x + input.texcoord8.x * g_transformParams.x;
    float sum2 = product1.y + g_transformParams.y * g_transformParams.z;
    float4 rotationTextureSample = tex2Dlod(g_rotationSampler, float4(float2(sum1, sum2), 0.0, 0.0));
    float4 transformTextureSample = tex2Dlod(g_transformSampler, float4(float2(sum1, sum2), 0.0, 0.0));
    float2 direction = normalize(float2(rotationTextureSample.z - rotationTextureSample.x * 0.0,
        rotationTextureSample.x * 0.0 - rotationTextureSample.y));
    float dotProduct = dot(input.position0.yzw, float3(direction.y, rotationTextureSample.z, transformTextureSample.z));
    float4 sum3 = dot(input.position0.xzw, float3(1.0, rotationTextureSample.x, transformTextureSample.x)) * sum
        + (g_worldMatrix[1].w * g_viewProjMat[3]
        + (g_worldMatrix[1].z * g_viewProjMat[2] + (g_worldMatrix[1].x * g_viewProjMat[0] + product)))
        * dot(input.position0.yzw, float3(direction.x, rotationTextureSample.y, transformTextureSample.y));
    float4 sum4 = g_worldMatrix[2].z * g_viewProjMat[2]
        + (g_worldMatrix[2].x * g_viewProjMat[0] + g_worldMatrix[2].y * g_viewProjMat[1]);
    output.sv_position0 = dotProduct * (g_worldMatrix[2].w * g_viewProjMat[3] + sum4) + sum3
        + (g_worldMatrix[3].w * g_viewProjMat[3]
        + (g_worldMatrix[3].z * g_viewProjMat[2]
        + (g_worldMatrix[3].x * g_viewProjMat[0] + g_worldMatrix[3].y * g_viewProjMat[1])));
    output.texcoord0 = 0.0;
    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT input, uniform int SelectionMode)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - g_DRRParams.zw;
    float2 product = min(sum, input.texcoord1) * g_DRRParams.xy;
    float4 colorIdMapSample = tex2Dlod(g_colorIdMapSampler, float4(product, 0.0, 0.0));
    float3 sum1 = g_screen.zww * float3(-2.0, -1.0, 0.0) + input.texcoord1.xyy;
    float3 product1 = min(sum.xyy, sum1) * g_DRRParams.xyy;
    float3 value;
    if (SelectionMode != 2)
    {
        value = product1;
    }
    else
    {
        value = min(sum1, sum.xyy) * g_DRRParams.xyy;
    }
    float sum2 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(value.xy, 0.0, 0.0)).x;
    float product2 = min(sum.y, g_screen.w + input.texcoord1.y) * g_DRRParams.y;
    float product3 = min(sum.y, g_screen.w * 2.0 + input.texcoord1.y) * g_DRRParams.y;
    float sum3 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product1.x, product2), 0.0, 0.0)).x;
    float sum4 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product1.x, product3), 0.0, 0.0)).x;
    float2 product4 = min(sum, g_screen.zw * float2(-1.0, -2.0) + input.texcoord1) * g_DRRParams.xy;
    float sum5 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(product4, 0.0, 0.0)).x;
    float sum6 = abs(sum5) + (abs(sum4)
        + (abs(sum3) + (abs(colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(value.xz, 0.0, 0.0)).x)
        + abs(sum2))));
    float sum7 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product4.x, product1.z), 0.0, 0.0)).x;
    float sum8 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product4.x, product2), 0.0, 0.0)).x;
    float sum9 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product4.x, product3), 0.0, 0.0)).x;
    float product5 = min(sum.x, g_screen.z * 0.0 + input.texcoord1.x) * g_DRRParams.x;
    float sum10 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product5, product4.y), 0.0, 0.0)).x;
    float sum11 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product5, product1.y), 0.0, 0.0)).x;
    float sum12 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product5, product2), 0.0, 0.0)).x;
    float sum13 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product5, product3), 0.0, 0.0)).x;
    float sum14 = abs(sum13)
        + (abs(sum12) + (abs(sum11) + (abs(sum10) + (abs(sum9) + (abs(sum8) + (abs(sum7) + sum6))))));
    float product6 = min(sum.x, g_screen.z + input.texcoord1.x) * g_DRRParams.x;
    float sum15 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product6, product4.y), 0.0, 0.0)).x;
    float sum16 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product6, product1.y), 0.0, 0.0)).x;
    float sum17 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product6, product1.z), 0.0, 0.0)).x;
    float sum18 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product6, product3), 0.0, 0.0)).x;
    float product7 = min(sum.x, g_screen.z * 2.0 + input.texcoord1.x) * g_DRRParams.x;
    float sum19 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product7, product4.y), 0.0, 0.0)).x;
    float sum20 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product7, product1.y), 0.0, 0.0)).x;
    float sum21 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product7, product1.z), 0.0, 0.0)).x;
    float sum22 = abs(sum21)
        + (abs(sum20) + (abs(sum19) + (abs(sum18) + (abs(sum17) + (abs(sum16) + (abs(sum15) + sum14))))));
    float sum23 = colorIdMapSample.x - tex2Dlod(g_colorIdMapSampler, float4(float2(product7, product2), 0.0, 0.0)).x;
    bool condition = 0.003921569 < abs((SelectionMode != 2 ? g_selectedRegion.x : 0.007843138) - colorIdMapSample.x);
    float3 value1 = condition ? g_blurColor.xyz : g_selectedEdgeColor.xyz;
    float value2 = sqrt(condition ? tex2Dlod(g_blurredMaskSampler, float4(product, 0.0, 0.0)).w : 0.0);
    output.sv_target0 = float4(value1, max(condition ? 0.0 : 0.00001 < abs(sum23) + sum22 ? 1.0 : 0.0, value2)
        * g_opacityMultiplier * 0.6);
    if (SelectionMode != 2)
    {
        if (g_selectedRegion.x < 0.003921569)
        {
            discard;
        }
    }
    return output;
}

technique BLUR_MASK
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
        PixelShader = compile ps_4_0 fxo_entry1(g_selectionMode);
    }
}

technique EDGE_DETECT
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_debugColorIdMode, g_edgeDetectMode);
    }
}

technique EDGE_DETECT_STENCIL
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 136;
            StencilMask = 255;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_debugColorIdMode, g_edgeDetectMode);
    }
}

technique READBACK_SELECTION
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
            DepthFunc = ALWAYS;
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
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique RENDER_MASK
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (g_doubleSided) ? NONE : CCW;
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5(g_debugColorIdMode, g_depthOnly, g_selectionMode, g_usePreciseEdge);
    }
}

technique RENDER_MASK_SKINNED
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (g_doubleSided) ? NONE : CCW;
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
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry5(g_debugColorIdMode, g_depthOnly, g_selectionMode, g_usePreciseEdge);
    }
}

technique RENDER_MASK_TRACKS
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (g_doubleSided) ? NONE : CCW;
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
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry5(g_debugColorIdMode, g_depthOnly, g_selectionMode, g_usePreciseEdge);
    }
}

technique SELECTED_REGION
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry8(g_selectionMode);
    }
}

