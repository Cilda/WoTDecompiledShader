// Decompiled by fxopack.

struct fxo_geometry_input_2 { float4 field0 : SV_Position0; float3 field1 : TEXCOORD0; float3 field2 : NORMAL0; float2 field3 : TEXCOORD1; };
struct fxo_geometry_output_2 { float4 field0 : SV_Position0; float3 field1 : TEXCOORD0; float3 field2 : NORMAL0; float2 field3 : TEXCOORD1; };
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
    float4 g_HDRParams : HDRParams;
    float4 g_envLumMultipliers : EnvLumMultipliers;
    float4 g_gammaCorrection : GammaCorrection;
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

ubuffer GPUParticlesPerSystem
{
    uint g_particleStride;
    uint g_systemGpuId;
    uint g_particleBufferCapacity;
    bool g_physicalBaseEffect;
    uint4x4 g_fieldOffsets;
};

ubuffer GPUParticlesPerFrame
{
    float g_particleSpeedFactor;
    float g_particleTime;
    float g_particleDeltaTime;
    uint g_physicsSimulationCount;
    float g_physicsAccumulatedDeltaTime;
    float g_physicsTickTime;
    bool g_sniperMode;
    float g_gpuParticlesPerFramepadding1;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
uint g_meshSamplesCapacity;
uint g_numStructs;
float g_dissolveFactor < int exposed = 1; string name = "Factor"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 2, 0.01, 2}; >;
float g_dissolveEdgeThreshold < int exposed = 1; string name = "Edge Width"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
float g_dissolveUV1OffsetX < int exposed = 1; string name = "UV1 Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float g_dissolveUV1OffsetY < int exposed = 1; string name = "UV1 Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float g_dissolveUV2OffsetX < int exposed = 1; string name = "UV2 Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float g_dissolveUV2OffsetY < int exposed = 1; string name = "UV2 Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float4 g_dissolveEdgeColor < int exposed = 1; string name = "Edge Color"; string groupName = "Dissolve"; string control = "ColorPicker"; >;
float g_dissolveEdgeColorIntensity < int exposed = 1; string name = "Edge Color Intensity"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; >;
bool g_edgeGradient < int exposed = 1; string name = "Edge Gradient"; string groupName = "Dissolve"; >;
bool g_MultiplyBlend < int exposed = 1; string name = "Use multiply blending"; string groupName = "Dissolve"; >;
bool g_use2ndNoiseMap < int exposed = 1; string name = "Use 2nd Noise map"; string groupName = "Dissolve"; >;
float g_dissolveMapScale < int exposed = 1; string name = "UV Dissolve Details Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; >;
float g_dissolveMapScaleUV2 < int exposed = 1; string name = "UV2 Dissolve Regions Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; >;
float g_maskThreshold < int exposed = 1; string groupName = "Material.Mask"; string name = "Mask threshold"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; int trackProperty = 1; >;
float g_triangleScale < int exposed = 1; string groupName = "Material"; string name = "Triangle scale"; int trackProperty = 1; >;
bool g_useSecondUVSet < int exposed = 1; string groupName = "Material"; string name = "Use second UV set"; string control = "CheckBox"; int trackProperty = 1; >;
float g_lifeTimeParticle < int exposed = 1; string name = "Lifetime particle[0-1]"; string groupName = "Material"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
bool g_useDualUV < int exposed = 1; string name = "Use Dual UV"; string groupName = "Dissolve"; >;
bool g_useUV1likeUV2 < int exposed = 1; string name = "Use UV1 like UV2"; string desc = "If model don't have second UV channel use this"; string groupName = "Dissolve"; >;
bool g_useLifetimeForDissolve < int exposed = 1; string groupName = "Dissolve"; string name = "Use lifetime particle for animation"; string control = "CheckBox"; >;
bool g_useLifetimeUVOffsetForDissolve < int exposed = 1; string groupName = "Dissolve"; string name = "UV Offset animation"; string control = "CheckBox"; >;
float g_additionalStageDissolveFactor < int exposed = 1; string name = "Additioanl animation stage Dissolve Factor"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.1, 2}; >;

// --- selection variables ($Selection) ---
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < int exposed = 1; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < int exposed = 1; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < int exposed = 1; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < int exposed = 1; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool g_useMaskTexture < int exposed = 1; string groupName = "Material.Mask"; string name = "Use Mask"; int trackProperty = 1; > = false : [true, false];
selection bool g_useAlbedoTexture < int exposed = 0; string groupName = "Material"; string name = "Sample Albedo"; > = false : [true, false];
selection bool g_useMaskDissolve < int exposed = 1; string groupName = "Material"; string name = "use Mask Dissolve"; string control = "CheckBox"; > = false : [true, false];

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
Texture2D g_PMREM : PMREM;
Texture2D g_EnvBRDFLut : EnvBRDFLut;
Texture2D g_normalsGGXRough : NormalsGGXRough;
Texture2D g_hierarchicalZMap : HierarchicalZMap;
Texture2D g_staticDirtNormalMap : StaticDirtNormal;
Texture2D g_hammersleyLUT : HammersleyLUT;
Texture2D g_noiseMap : NoiseMap;
Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
Texture2D g_SSRMap : SSRmap;
Texture2D g_SSRSourceMap : SSRSourcemap;
Texture2D g_decalsBuffer0 : DecalsBuffer0;
Texture2D g_decalsBuffer1 : DecalsBuffer1;
Texture2D g_decalsBuffer2 : DecalsBuffer2;
Texture2D g_decalsBuffer3 : DecalsBuffer3;
Texture2D g_decalsBufferDepth : DecalsBufferDepth;
Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
Texture2D g_ditherTexture : DitherTexture;
Texture2D g_moments : OITMoments;
Texture2D g_opticalDepth : OITOpticalDepth;
Texture3D g_volumetricFogTexture : VolumetricFogTexture;
Texture2D g_asmIndexTexture : AsmIndexTexture;
Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
Texture2D g_asmDemTexture : AsmDemTexture;
Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
Texture3D g_shGrid3D : SHGrid;
Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Texture2D g_forceFieldTexture : ForceFieldTexture;
Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
Texture2D g_atlasTilesHM : TerrainAtlasHM;
Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
ByteAddressBuffer g_maxMeshSamplesCounterStatic;
ByteAddressBuffer g_meshSamplesCounterStatic;
StructuredBuffer g_meshSamplesStatic;
ByteAddressBuffer g_sensorDataStatic;
ByteAddressBuffer g_particlesStatic;
StructuredBuffer g_lastAliveList;
StructuredBuffer g_emitters;
StructuredBuffer g_vseModifiers;
Texture2DArray g_particleCurves;
Texture2DArray g_particleGradients;
Texture2D g_dissolveDetailMap < int exposed = 1; string name = "Dissolve Details Map"; string groupName = "Dissolve"; >;
Texture2D g_dissolveRegionsMap < int exposed = 1; string name = "Dissolve Regions Map"; string groupName = "Dissolve"; >;
Texture2D g_albedo < int exposed = 1; string groupName = "Material"; string name = "Albedo map"; >;
Texture2D g_mask < int exposed = 1; string groupName = "Material.Mask"; string name = "Mask map"; int trackProperty = 1; >;
RWByteAddressBuffer g_maxMeshSamplesCounter;
RWByteAddressBuffer g_meshSamplesCounter;
struct fxo_structured_element_32 { uint words[8]; };
RWStructuredBuffer<fxo_structured_element_32> g_meshSamples;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;
RWByteAddressBuffer g_targetToClean;

SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
sampler AlbedoSampler = sampler_state
{
    Texture = g_albedo;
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

sampler MaskSampler = sampler_state
{
    Texture = g_mask;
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
    float3 normal0 : NORMAL0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xy = input.texcoord1;

    o0.xyz = (v0.xyzx).xyz;
    o0.w = ((1.0f).xxxx).w;
    o1.xyz = (v0.xyzx).xyz;
    r0.xy = asuint((asfloat((asuint(v1.xxxx) >> (asuint(float4(asfloat(8u), asfloat(16u), 0.0f, 0.0f)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), 0.0f, 0.0f)), 32u) != 0u)))))).xy;
    r0.yz = asuint((float4(r0.xxyx))).yz;
    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
    r0.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_466 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    o2.xyz = (fxo_shader_fxo_precise_466).xyz;
    o3.xy = (v2.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    output.normal0 = o2.xyz;
    output.texcoord1 = o3.xy;
    return output;
}

void fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2)
{
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;
                uint4 r5 = 0u;

                v0.xyzw = input.sv_position0;
                v1.xyz = input.texcoord0;
                v2.xyz = input.normal0;
                v3.xy = input.texcoord1;

                precise float4 fxo_shader_fxo_precise_0 = v1.xxxx * (2048.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_97 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, (128000.0f).xxxx, asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_97)).x;
                precise float4 fxo_shader_fxo_precise_262 = mad(v1.yyyy, (4096.0f).xxxx, asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_262)).x;
                r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
                r0.x = (r0.xxxx * (747796405u).xxxx + (2891336453u).xxxx).x;
                r0.y = (r0.xxxx >> ((28u).xxxx & 31u)).y;
                r0.y = (r0.yyyy + (4u).xxxx).y;
                r0.y = (r0.xxxx >> (r0.yyyy & 31u)).y;
                r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) ^ asuint(asfloat(r0.yyyy))))).x;
                uint4 fxo_shader_fxo_mul_left_717 = asuint(asfloat(r0.xxxx));
                uint4 fxo_shader_fxo_mul_right_717 = asuint((5.638329e-29f).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_717 = (fxo_shader_fxo_mul_left_717 & 0xffffu) * (fxo_shader_fxo_mul_right_717 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_717 = (fxo_shader_fxo_mul_left_717 >> 16) * (fxo_shader_fxo_mul_right_717 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_717 = (fxo_shader_fxo_mul_left_717 & 0xffffu) * (fxo_shader_fxo_mul_right_717 >> 16);
                uint4 fxo_shader_fxo_mul_carry_717 = (fxo_shader_fxo_mul_partial_low_717 >> 16) + (fxo_shader_fxo_mul_partial_high_left_717 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_717 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_717 = (fxo_shader_fxo_mul_partial_low_717 & 0xffffu) | (fxo_shader_fxo_mul_carry_717 << 16);
                uint4 fxo_shader_fxo_mul_high_717 = (fxo_shader_fxo_mul_left_717 >> 16) * (fxo_shader_fxo_mul_right_717 >> 16) + (fxo_shader_fxo_mul_partial_high_left_717 >> 16) + (fxo_shader_fxo_mul_partial_high_right_717 >> 16) + (fxo_shader_fxo_mul_carry_717 >> 16);
                fxo_shader_fxo_mul_high_717 -= ((asint(fxo_shader_fxo_mul_left_717) < 0) ? fxo_shader_fxo_mul_right_717 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_717) < 0) ? fxo_shader_fxo_mul_left_717 : (0u).xxxx);
                r0.x = (fxo_shader_fxo_mul_low_717).x;
                r0.y = (r0.xxxx >> ((22u).xxxx & 31u)).y;
                r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) ^ asuint(asfloat(r0.yyyy))))).x;
                r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
                r0.x = (r0.xxxx + (1065353216u).xxxx).x;
                precise float4 fxo_shader_fxo_precise_1996 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_1996)).x;
                r0.y = asuint((float4(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_meshSamplesCapacity), asfloat(g_numStructs)).zzzz)))).y;
                r0.z = asuint((asfloat(g_maxMeshSamplesCounterStatic.Load4(asuint((0.0f).xxxx).x)).xxxx)).z;
                r0.z = asuint((float4(r0.zzzz))).z;
                precise float4 fxo_shader_fxo_precise_2391 = asfloat(r0.yyyy) / asfloat(r0.zzzz);
                r0.y = asuint((fxo_shader_fxo_precise_2391)).y;
                r0.x = asuint((asfloat((asfloat(r0.yyyy) < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    discard;
                }
                r0.xyzw = asuint((tex2Dlod(AlbedoSampler, float4(v3.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2767 = float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).zwzz * float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).yyyy;
                r1.xy = asuint((fxo_shader_fxo_precise_2767)).xy;
                precise float4 fxo_shader_fxo_precise_3122 = mad(float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).xxxx, float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).yyyy, float4(asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), g_additionalStageDissolveFactor, 0.0f).zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_3122)).z;
                r1.xyz = asuint((asuint(float4(asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), g_additionalStageDissolveFactor, 0.0f).yyxy) != 0u ? asfloat(r1.xyzx) : float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).zwxz)).xyz;
                if (asuint((float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).zzzz).x) != 0u) {
                    if (asuint((float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).wwww).x) == 0u) {
                        precise float4 fxo_shader_fxo_precise_4386 = asfloat(r1.xyxx) + v3.xyxx;
                        r2.xy = asuint((fxo_shader_fxo_precise_4386)).xy;
                        precise float4 fxo_shader_fxo_precise_4513 = asfloat(r2.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).xxxx;
                        r2.xy = asuint((fxo_shader_fxo_precise_4513)).xy;
                        r1.w = asuint((g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r2.xyxx).xy).yzwx)).w;
                        precise float4 fxo_shader_fxo_precise_4842 = (-asfloat(r1.zzzz)) + asfloat(r1.wwww);
                        r2.x = asuint((fxo_shader_fxo_precise_4842)).x;
                        precise float4 fxo_shader_fxo_precise_4979 = asfloat(r2.xxxx) + float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy;
                        r2.x = asuint((fxo_shader_fxo_precise_4979)).x;
                        r2.y = asuint((asfloat((asfloat(r2.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
                        if (asuint((asfloat(r2.yyyy)).x) != 0u) {
                            discard;
                        }
                        r1.w = asuint((asfloat((asfloat(r1.zzzz) >= asfloat(r1.wwww)) ? 0xffffffffu : 0u))).w;
                        r2.y = (r1.wwww & (1065353216u).xxxx).y;
                        precise float4 fxo_shader_fxo_precise_5532 = float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy + (1e-04f).xxxx;
                        r2.z = asuint((fxo_shader_fxo_precise_5532)).z;
                        r2.x = asuint((max(asfloat(r2.xxxx), (0.0f).xxxx))).x;
                        r2.x = asuint((min(asfloat(r2.zzzz), asfloat(r2.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5880 = asfloat(r2.xxxx) / asfloat(r2.zzzz);
                        r2.x = asuint((fxo_shader_fxo_precise_5880)).x;
                        precise float4 fxo_shader_fxo_precise_6014 = asfloat(r0.xyzx) + (-float4(g_dissolveEdgeColor.x, g_dissolveEdgeColor.y, g_dissolveEdgeColor.z, g_dissolveEdgeColor.w).xyzx);
                        r3.xyz = asuint((fxo_shader_fxo_precise_6014)).xyz;
                        precise float4 fxo_shader_fxo_precise_6242 = mad(asfloat(r2.xxxx), asfloat(r3.xyzx), float4(g_dissolveEdgeColor.x, g_dissolveEdgeColor.y, g_dissolveEdgeColor.z, g_dissolveEdgeColor.w).xyzx);
                        r3.xyz = asuint((fxo_shader_fxo_precise_6242)).xyz;
                        precise float4 fxo_shader_fxo_precise_6489 = (-asfloat(r2.xxxx)) + (1.0f).xxxx;
                        r3.w = asuint((fxo_shader_fxo_precise_6489)).w;
                        precise float4 fxo_shader_fxo_precise_6621 = (-asfloat(r0.xxyz)) + float4(g_dissolveEdgeColor.x, g_dissolveEdgeColor.y, g_dissolveEdgeColor.z, g_dissolveEdgeColor.w).xxyz;
                        r2.xzw = asuint((fxo_shader_fxo_precise_6621)).xzw;
                        precise float4 fxo_shader_fxo_precise_6849 = mad(asfloat(r2.yyyy), asfloat(r2.xzwx), asfloat(r0.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_6849)).xyz;
                        r2.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? (0.0f).xxxx : (1.0f).xxxx)).w;
                        r2.xyzw = asuint((asuint(float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r3.xyzw) : asfloat(r2.xyzw))).xyzw;
                        r3.xyz = asuint((asfloat(r0.xyzx))).xyz;
                        r3.w = asuint(((0.0f).xxxx)).w;
                        r2.xyzw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xyzw) : asfloat(r3.xyzw))).xyzw;
                    }
                    else {
                        precise float4 fxo_shader_fxo_precise_7602 = asfloat(r1.xyxx) + v3.xyxx;
                        r3.xy = asuint((fxo_shader_fxo_precise_7602)).xy;
                        precise float4 fxo_shader_fxo_precise_7729 = asfloat(r3.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).xxxx;
                        r3.xy = asuint((fxo_shader_fxo_precise_7729)).xy;
                        r1.w = asuint((g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r3.xyxx).xy).yzwx)).w;
                        precise float4 fxo_shader_fxo_precise_8058 = float4(g_dissolveEdgeColor.x, g_dissolveEdgeColor.y, g_dissolveEdgeColor.z, g_dissolveEdgeColor.w).xyzx * float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).xxxx;
                        r3.xyz = asuint((fxo_shader_fxo_precise_8058)).xyz;
                        if (asuint((float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).wwww).x) != 0u) {
                            precise float4 fxo_shader_fxo_precise_8669 = float4(g_dissolveUV2OffsetX, g_dissolveUV2OffsetY, 0.0f, 0.0f).xyxx * float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).yyyy;
                            r4.xy = asuint((fxo_shader_fxo_precise_8669)).xy;
                            r4.xy = asuint((asuint(float4(asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), g_additionalStageDissolveFactor, 0.0f).yyyy) != 0u ? asfloat(r4.xyxx) : float4(g_dissolveUV2OffsetX, g_dissolveUV2OffsetY, 0.0f, 0.0f).xyxx)).xy;
                            precise float4 fxo_shader_fxo_precise_9329 = asfloat(r4.xyxx) + v3.xyxx;
                            r4.xy = asuint((fxo_shader_fxo_precise_9329)).xy;
                            precise float4 fxo_shader_fxo_precise_9464 = asfloat(r4.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).yyyy;
                            r4.xy = asuint((fxo_shader_fxo_precise_9464)).xy;
                            r3.w = asuint((g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r4.xyxx).xy).yzwx)).w;
                            precise float4 fxo_shader_fxo_precise_9806 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                            r4.x = asuint((fxo_shader_fxo_precise_9806)).x;
                            precise float4 fxo_shader_fxo_precise_9946 = saturate(mad(asfloat(r3.wwww), asfloat(r4.xxxx), asfloat(r1.wwww)));
                            r4.x = asuint((fxo_shader_fxo_precise_9946)).x;
                            precise float4 fxo_shader_fxo_precise_10120 = asfloat(r3.wwww) * asfloat(r4.xxxx);
                            r4.x = asuint((fxo_shader_fxo_precise_10120)).x;
                            precise float4 fxo_shader_fxo_precise_10264 = asfloat(r1.wwww) * asfloat(r3.wwww);
                            r3.w = asuint((fxo_shader_fxo_precise_10264)).w;
                            r3.w = asuint((asuint(float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r3.wwww) : asfloat(r4.xxxx))).w;
                        }
                        else {
                            r3.w = asuint((asfloat(r1.wwww))).w;
                        }
                        precise float4 fxo_shader_fxo_precise_10779 = (-asfloat(r1.zzzz)) + asfloat(r3.wwww);
                        r4.x = asuint((fxo_shader_fxo_precise_10779)).x;
                        precise float4 fxo_shader_fxo_precise_10918 = asfloat(r4.xxxx) + float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy;
                        r4.x = asuint((fxo_shader_fxo_precise_10918)).x;
                        r4.y = asuint((asfloat((asfloat(r4.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
                        if (asuint((asfloat(r4.yyyy)).x) != 0u) {
                            discard;
                        }
                        r3.w = asuint((asfloat((asfloat(r1.zzzz) >= asfloat(r3.wwww)) ? 0xffffffffu : 0u))).w;
                        precise float4 fxo_shader_fxo_precise_11421 = float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy + (1e-04f).xxxx;
                        r4.y = asuint((fxo_shader_fxo_precise_11421)).y;
                        r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
                        r4.x = asuint((min(asfloat(r4.yyyy), asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_11773 = asfloat(r4.xxxx) / asfloat(r4.yyyy);
                        r4.x = asuint((fxo_shader_fxo_precise_11773)).x;
                        precise float4 fxo_shader_fxo_precise_11909 = mad((-float4(g_dissolveEdgeColor.x, g_dissolveEdgeColor.y, g_dissolveEdgeColor.z, g_dissolveEdgeColor.w).xxyz), float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).xxxx, asfloat(r0.xxyz));
                        r4.yzw = asuint((fxo_shader_fxo_precise_11909)).yzw;
                        precise float4 fxo_shader_fxo_precise_12327 = mad(asfloat(r4.xxxx), asfloat(r4.yzwy), asfloat(r3.xyzx));
                        r5.xyz = asuint((fxo_shader_fxo_precise_12327)).xyz;
                        precise float4 fxo_shader_fxo_precise_12489 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                        r5.w = asuint((fxo_shader_fxo_precise_12489)).w;
                        r1.w = asuint((asfloat((asfloat(r1.zzzz) >= asfloat(r1.wwww)) ? 0xffffffffu : 0u))).w;
                        r3.x = (r1.wwww & (1065353216u).xxxx).x;
                        precise float4 fxo_shader_fxo_precise_12775 = mad(float4(g_dissolveEdgeColor.x, g_dissolveEdgeColor.y, g_dissolveEdgeColor.z, g_dissolveEdgeColor.w).xyzx, float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).xxxx, (-asfloat(r0.xyzx)));
                        r4.xyz = asuint((fxo_shader_fxo_precise_12775)).xyz;
                        precise float4 fxo_shader_fxo_precise_13193 = mad(asfloat(r3.xxxx), asfloat(r4.xyzx), asfloat(r0.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_13193)).xyz;
                        r4.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? (0.0f).xxxx : (1.0f).xxxx)).w;
                        r4.xyzw = asuint((asuint(float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r5.xyzw) : asfloat(r4.xyzw))).xyzw;
                        r5.xyz = asuint((asfloat(r0.xyzx))).xyz;
                        r5.w = asuint(((0.0f).xxxx)).w;
                        r2.xyzw = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r5.xyzw))).xyzw;
                    }
                }
                else {
                    precise float4 fxo_shader_fxo_precise_13950 = asfloat(r1.xyxx) + v3.xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_13950)).xy;
                    precise float4 fxo_shader_fxo_precise_14071 = asfloat(r1.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).xxxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_14071)).xy;
                    r1.x = asuint((g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r1.xyxx).xy).xyzw)).x;
                    precise float4 fxo_shader_fxo_precise_14390 = (-asfloat(r1.zzzz)) + asfloat(r1.xxxx);
                    r1.y = asuint((fxo_shader_fxo_precise_14390)).y;
                    precise float4 fxo_shader_fxo_precise_14521 = asfloat(r1.yyyy) + float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy;
                    r1.y = asuint((fxo_shader_fxo_precise_14521)).y;
                    r1.w = asuint((asfloat((asfloat(r1.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r1.wwww)).x) != 0u) {
                        discard;
                    }
                    r1.x = asuint((asfloat((asfloat(r1.zzzz) >= asfloat(r1.xxxx)) ? 0xffffffffu : 0u))).x;
                    r1.z = (r1.xxxx & (1065353216u).xxxx).z;
                    precise float4 fxo_shader_fxo_precise_15045 = float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy + (1e-04f).xxxx;
                    r1.w = asuint((fxo_shader_fxo_precise_15045)).w;
                    r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
                    r1.y = asuint((min(asfloat(r1.wwww), asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_15381 = asfloat(r1.yyyy) / asfloat(r1.wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_15381)).y;
                    precise float4 fxo_shader_fxo_precise_15509 = asfloat(r0.xyzx) + (-float4(g_dissolveEdgeColor.x, g_dissolveEdgeColor.y, g_dissolveEdgeColor.z, g_dissolveEdgeColor.w).xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_15509)).xyz;
                    precise float4 fxo_shader_fxo_precise_15731 = mad(asfloat(r1.yyyy), asfloat(r3.xyzx), float4(g_dissolveEdgeColor.x, g_dissolveEdgeColor.y, g_dissolveEdgeColor.z, g_dissolveEdgeColor.w).xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_15731)).xyz;
                    precise float4 fxo_shader_fxo_precise_15972 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_15972)).w;
                    precise float4 fxo_shader_fxo_precise_16098 = (-asfloat(r0.xyzx)) + float4(g_dissolveEdgeColor.x, g_dissolveEdgeColor.y, g_dissolveEdgeColor.z, g_dissolveEdgeColor.w).xyzx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_16098)).xyz;
                    precise float4 fxo_shader_fxo_precise_16320 = mad(asfloat(r1.zzzz), asfloat(r4.xyzx), asfloat(r0.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_16320)).xyz;
                    r4.w = asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (1.0f).xxxx)).w;
                    r3.xyzw = asuint((asuint(float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw))).xyzw;
                    r4.xyz = asuint((asfloat(r0.xyzx))).xyz;
                    r4.w = asuint(((0.0f).xxxx)).w;
                    r2.xyzw = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw))).xyzw;
                }
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.x = asuint((asfloat((asfloat(r2.wwww) < float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).zzzz) ? 0xffffffffu : 0u))).x;
            }
            else {

                v0.xyzw = input.sv_position0;
                v1.xyz = input.texcoord0;
                v2.xyz = input.normal0;
                v3.xy = input.texcoord1;

                precise float4 fxo_shader_fxo_precise_0 = v1.xxxx * (2048.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_97 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, (128000.0f).xxxx, asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_97)).x;
                precise float4 fxo_shader_fxo_precise_262 = mad(v1.yyyy, (4096.0f).xxxx, asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_262)).x;
                r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
                r0.x = (r0.xxxx * (747796405u).xxxx + (2891336453u).xxxx).x;
                r0.y = (r0.xxxx >> ((28u).xxxx & 31u)).y;
                r0.y = (r0.yyyy + (4u).xxxx).y;
                r0.y = (r0.xxxx >> (r0.yyyy & 31u)).y;
                r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) ^ asuint(asfloat(r0.yyyy))))).x;
                uint4 fxo_shader_fxo_mul_left_717 = asuint(asfloat(r0.xxxx));
                uint4 fxo_shader_fxo_mul_right_717 = asuint((5.638329e-29f).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_717 = (fxo_shader_fxo_mul_left_717 & 0xffffu) * (fxo_shader_fxo_mul_right_717 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_717 = (fxo_shader_fxo_mul_left_717 >> 16) * (fxo_shader_fxo_mul_right_717 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_717 = (fxo_shader_fxo_mul_left_717 & 0xffffu) * (fxo_shader_fxo_mul_right_717 >> 16);
                uint4 fxo_shader_fxo_mul_carry_717 = (fxo_shader_fxo_mul_partial_low_717 >> 16) + (fxo_shader_fxo_mul_partial_high_left_717 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_717 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_717 = (fxo_shader_fxo_mul_partial_low_717 & 0xffffu) | (fxo_shader_fxo_mul_carry_717 << 16);
                uint4 fxo_shader_fxo_mul_high_717 = (fxo_shader_fxo_mul_left_717 >> 16) * (fxo_shader_fxo_mul_right_717 >> 16) + (fxo_shader_fxo_mul_partial_high_left_717 >> 16) + (fxo_shader_fxo_mul_partial_high_right_717 >> 16) + (fxo_shader_fxo_mul_carry_717 >> 16);
                fxo_shader_fxo_mul_high_717 -= ((asint(fxo_shader_fxo_mul_left_717) < 0) ? fxo_shader_fxo_mul_right_717 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_717) < 0) ? fxo_shader_fxo_mul_left_717 : (0u).xxxx);
                r0.x = (fxo_shader_fxo_mul_low_717).x;
                r0.y = (r0.xxxx >> ((22u).xxxx & 31u)).y;
                r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) ^ asuint(asfloat(r0.yyyy))))).x;
                r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
                r0.x = (r0.xxxx + (1065353216u).xxxx).x;
                precise float4 fxo_shader_fxo_precise_1996 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_1996)).x;
                r0.y = asuint((float4(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_meshSamplesCapacity), asfloat(g_numStructs)).zzzz)))).y;
                r0.z = asuint((asfloat(g_maxMeshSamplesCounterStatic.Load4(asuint((0.0f).xxxx).x)).xxxx)).z;
                r0.z = asuint((float4(r0.zzzz))).z;
                precise float4 fxo_shader_fxo_precise_2391 = asfloat(r0.yyyy) / asfloat(r0.zzzz);
                r0.y = asuint((fxo_shader_fxo_precise_2391)).y;
                r0.x = asuint((asfloat((asfloat(r0.yyyy) < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
            }
        }
        else {

            v0.xyzw = input.sv_position0;
            v1.xyz = input.texcoord0;
            v2.xyz = input.normal0;
            v3.xy = input.texcoord1;

            precise float4 fxo_shader_fxo_precise_0 = v1.xxxx * (2048.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_0)).x;
            precise float4 fxo_shader_fxo_precise_97 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, (128000.0f).xxxx, asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_97)).x;
            precise float4 fxo_shader_fxo_precise_262 = mad(v1.yyyy, (4096.0f).xxxx, asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_262)).x;
            r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
            r0.x = (r0.xxxx * (747796405u).xxxx + (2891336453u).xxxx).x;
            r0.y = (r0.xxxx >> ((28u).xxxx & 31u)).y;
            r0.y = (r0.yyyy + (4u).xxxx).y;
            r0.y = (r0.xxxx >> (r0.yyyy & 31u)).y;
            r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) ^ asuint(asfloat(r0.yyyy))))).x;
            uint4 fxo_shader_fxo_mul_left_717 = asuint(asfloat(r0.xxxx));
            uint4 fxo_shader_fxo_mul_right_717 = asuint((5.638329e-29f).xxxx);
            uint4 fxo_shader_fxo_mul_partial_low_717 = (fxo_shader_fxo_mul_left_717 & 0xffffu) * (fxo_shader_fxo_mul_right_717 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_left_717 = (fxo_shader_fxo_mul_left_717 >> 16) * (fxo_shader_fxo_mul_right_717 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_right_717 = (fxo_shader_fxo_mul_left_717 & 0xffffu) * (fxo_shader_fxo_mul_right_717 >> 16);
            uint4 fxo_shader_fxo_mul_carry_717 = (fxo_shader_fxo_mul_partial_low_717 >> 16) + (fxo_shader_fxo_mul_partial_high_left_717 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_717 & 0xffffu);
            uint4 fxo_shader_fxo_mul_low_717 = (fxo_shader_fxo_mul_partial_low_717 & 0xffffu) | (fxo_shader_fxo_mul_carry_717 << 16);
            uint4 fxo_shader_fxo_mul_high_717 = (fxo_shader_fxo_mul_left_717 >> 16) * (fxo_shader_fxo_mul_right_717 >> 16) + (fxo_shader_fxo_mul_partial_high_left_717 >> 16) + (fxo_shader_fxo_mul_partial_high_right_717 >> 16) + (fxo_shader_fxo_mul_carry_717 >> 16);
            fxo_shader_fxo_mul_high_717 -= ((asint(fxo_shader_fxo_mul_left_717) < 0) ? fxo_shader_fxo_mul_right_717 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_717) < 0) ? fxo_shader_fxo_mul_left_717 : (0u).xxxx);
            r0.x = (fxo_shader_fxo_mul_low_717).x;
            r0.y = (r0.xxxx >> ((22u).xxxx & 31u)).y;
            r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) ^ asuint(asfloat(r0.yyyy))))).x;
            r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
            r0.x = (r0.xxxx + (1065353216u).xxxx).x;
            precise float4 fxo_shader_fxo_precise_1996 = asfloat(r0.xxxx) + (-1.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_1996)).x;
            r0.y = asuint((float4(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_meshSamplesCapacity), asfloat(g_numStructs)).zzzz)))).y;
            r0.z = asuint((asfloat(g_maxMeshSamplesCounterStatic.Load4(asuint((0.0f).xxxx).x)).xxxx)).z;
            r0.z = asuint((float4(r0.zzzz))).z;
            precise float4 fxo_shader_fxo_precise_2391 = asfloat(r0.yyyy) / asfloat(r0.zzzz);
            r0.y = asuint((fxo_shader_fxo_precise_2391)).y;
            r0.x = asuint((asfloat((asfloat(r0.yyyy) < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
        }
    }
    else {

        v0.xyzw = input.sv_position0;
        v1.xyz = input.texcoord0;
        v2.xyz = input.normal0;
        v3.xy = input.texcoord1;

        precise float4 fxo_shader_fxo_precise_0 = v1.xxxx * (2048.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_0)).x;
        precise float4 fxo_shader_fxo_precise_97 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, (128000.0f).xxxx, asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_97)).x;
        precise float4 fxo_shader_fxo_precise_262 = mad(v1.yyyy, (4096.0f).xxxx, asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_262)).x;
        r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
        r0.x = (r0.xxxx * (747796405u).xxxx + (2891336453u).xxxx).x;
        r0.y = (r0.xxxx >> ((28u).xxxx & 31u)).y;
        r0.y = (r0.yyyy + (4u).xxxx).y;
        r0.y = (r0.xxxx >> (r0.yyyy & 31u)).y;
        r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) ^ asuint(asfloat(r0.yyyy))))).x;
        uint4 fxo_shader_fxo_mul_left_717 = asuint(asfloat(r0.xxxx));
        uint4 fxo_shader_fxo_mul_right_717 = asuint((5.638329e-29f).xxxx);
        uint4 fxo_shader_fxo_mul_partial_low_717 = (fxo_shader_fxo_mul_left_717 & 0xffffu) * (fxo_shader_fxo_mul_right_717 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_left_717 = (fxo_shader_fxo_mul_left_717 >> 16) * (fxo_shader_fxo_mul_right_717 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_right_717 = (fxo_shader_fxo_mul_left_717 & 0xffffu) * (fxo_shader_fxo_mul_right_717 >> 16);
        uint4 fxo_shader_fxo_mul_carry_717 = (fxo_shader_fxo_mul_partial_low_717 >> 16) + (fxo_shader_fxo_mul_partial_high_left_717 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_717 & 0xffffu);
        uint4 fxo_shader_fxo_mul_low_717 = (fxo_shader_fxo_mul_partial_low_717 & 0xffffu) | (fxo_shader_fxo_mul_carry_717 << 16);
        uint4 fxo_shader_fxo_mul_high_717 = (fxo_shader_fxo_mul_left_717 >> 16) * (fxo_shader_fxo_mul_right_717 >> 16) + (fxo_shader_fxo_mul_partial_high_left_717 >> 16) + (fxo_shader_fxo_mul_partial_high_right_717 >> 16) + (fxo_shader_fxo_mul_carry_717 >> 16);
        fxo_shader_fxo_mul_high_717 -= ((asint(fxo_shader_fxo_mul_left_717) < 0) ? fxo_shader_fxo_mul_right_717 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_717) < 0) ? fxo_shader_fxo_mul_left_717 : (0u).xxxx);
        r0.x = (fxo_shader_fxo_mul_low_717).x;
        r0.y = (r0.xxxx >> ((22u).xxxx & 31u)).y;
        r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) ^ asuint(asfloat(r0.yyyy))))).x;
        r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
        r0.x = (r0.xxxx + (1065353216u).xxxx).x;
        precise float4 fxo_shader_fxo_precise_1996 = asfloat(r0.xxxx) + (-1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_1996)).x;
        r0.y = asuint((float4(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_meshSamplesCapacity), asfloat(g_numStructs)).zzzz)))).y;
        r0.z = asuint((asfloat(g_maxMeshSamplesCounterStatic.Load4(asuint((0.0f).xxxx).x)).xxxx)).z;
        r0.z = asuint((float4(r0.zzzz))).z;
        precise float4 fxo_shader_fxo_precise_2391 = asfloat(r0.yyyy) / asfloat(r0.zzzz);
        r0.y = asuint((fxo_shader_fxo_precise_2391)).y;
        r0.x = asuint((asfloat((asfloat(r0.yyyy) < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
    }
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        discard;
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.x = asuint((dot(v2.xyzx.xyz, v2.xyzx.xyz).xxxx)).x;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_17366 = asfloat(r0.xxxx) * v2.xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_17366)).xy;
                precise float4 fxo_shader_fxo_precise_17479 = asfloat(r2.xyzx) * float4(255.0f, 255.0f, 255.0f, 0.0f);
                r0.xyz = asuint((fxo_shader_fxo_precise_17479)).xyz;
                r0.xyz = asuint((asfloat(uint4(asfloat(r0.xyzx))))).xyz;
                r0.yz = asuint((asfloat((asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u))) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u))) | ((asuint(asfloat(r0.yyzy)) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u))) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u)))))).yz;
                r0.x = asuint((asfloat((asuint(asfloat(r0.yyyy)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(24u)).xxxx) & 31u))) | ((asuint(asfloat(r0.xxxx)) << (asuint((asfloat(24u)).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(24u)).xxxx) & 31u)))))).x;
                r0.x = (r0.xxxx + r0.zzzz).x;
                precise float4 fxo_shader_fxo_precise_18743 = asfloat(r0.wwww) * (255.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_18743)).y;
                r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
                r1.w = asuint((asfloat((asuint(asfloat(r0.xxxx)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u))) | ((asuint(asfloat(r0.yyyy)) << (asuint((0.0f).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u)))))).w;
                uint fxo_shader_fxo_atomic_previous_19356;
                g_meshSamplesCounter.InterlockedAdd(asuint((0.0f).xxxx).x, asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_19356);
                r0.x = (fxo_shader_fxo_atomic_previous_19356.xxxx).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_2668 = float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).zwzz * float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).yyyy;
                r0.xy = asuint((fxo_shader_fxo_precise_2668)).xy;
                precise float4 fxo_shader_fxo_precise_3023 = mad(float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).xxxx, float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).yyyy, float4(asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), g_additionalStageDissolveFactor, 0.0f).zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_3023)).z;
                r0.xyz = asuint((asuint(float4(asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), g_additionalStageDissolveFactor, 0.0f).yyxy) != 0u ? asfloat(r0.xyzx) : float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).zwxz)).xyz;
                if (asuint((float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).zzzz).x) != 0u) {
                    if (asuint((float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).wwww).x) == 0u) {
                        precise float4 fxo_shader_fxo_precise_4287 = asfloat(r0.xyxx) + v3.xyxx;
                        r1.xy = asuint((fxo_shader_fxo_precise_4287)).xy;
                        precise float4 fxo_shader_fxo_precise_4414 = asfloat(r1.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).xxxx;
                        r1.xy = asuint((fxo_shader_fxo_precise_4414)).xy;
                        r0.w = asuint((g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r1.xyxx).xy).yzwx)).w;
                        precise float4 fxo_shader_fxo_precise_4743 = (-asfloat(r0.zzzz)) + asfloat(r0.wwww);
                        r1.x = asuint((fxo_shader_fxo_precise_4743)).x;
                        precise float4 fxo_shader_fxo_precise_4880 = asfloat(r1.xxxx) + float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4880)).x;
                        r1.y = asuint((asfloat((asfloat(r1.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
                        if (asuint((asfloat(r1.yyyy)).x) != 0u) {
                            discard;
                        }
                        r0.w = asuint((asfloat((asfloat(r0.zzzz) >= asfloat(r0.wwww)) ? 0xffffffffu : 0u))).w;
                        precise float4 fxo_shader_fxo_precise_5380 = float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy + (1e-04f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5380)).y;
                        r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                        r1.x = asuint((min(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5728 = asfloat(r1.xxxx) / asfloat(r1.yyyy);
                        r1.x = asuint((fxo_shader_fxo_precise_5728)).x;
                        precise float4 fxo_shader_fxo_precise_5862 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_5862)).x;
                        r1.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? (0.0f).xxxx : (1.0f).xxxx)).y;
                        r1.x = asuint((asuint(float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                        r0.w = (r0.wwww & r1.xxxx).w;
                    }
                    else {
                        precise float4 fxo_shader_fxo_precise_6418 = asfloat(r0.xyxx) + v3.xyxx;
                        r1.xy = asuint((fxo_shader_fxo_precise_6418)).xy;
                        precise float4 fxo_shader_fxo_precise_6545 = asfloat(r1.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).xxxx;
                        r1.xy = asuint((fxo_shader_fxo_precise_6545)).xy;
                        r1.x = asuint((g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r1.xyxx).xy).xyzw)).x;
                        if (asuint((float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).wwww).x) != 0u) {
                            precise float4 fxo_shader_fxo_precise_7094 = float4(g_dissolveUV2OffsetX, g_dissolveUV2OffsetY, 0.0f, 0.0f).xxyx * float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).yyyy;
                            r1.yz = asuint((fxo_shader_fxo_precise_7094)).yz;
                            r1.yz = asuint((asuint(float4(asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), g_additionalStageDissolveFactor, 0.0f).yyyy) != 0u ? asfloat(r1.yyzy) : float4(g_dissolveUV2OffsetX, g_dissolveUV2OffsetY, 0.0f, 0.0f).xxyx)).yz;
                            precise float4 fxo_shader_fxo_precise_7754 = asfloat(r1.yyzy) + v3.xxyx;
                            r1.yz = asuint((fxo_shader_fxo_precise_7754)).yz;
                            precise float4 fxo_shader_fxo_precise_7889 = asfloat(r1.yyzy) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).yyyy;
                            r1.yz = asuint((fxo_shader_fxo_precise_7889)).yz;
                            r1.y = asuint((g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r1.yzyy).xy).yxzw)).y;
                            precise float4 fxo_shader_fxo_precise_8231 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                            r1.z = asuint((fxo_shader_fxo_precise_8231)).z;
                            precise float4 fxo_shader_fxo_precise_8371 = saturate(mad(asfloat(r1.yyyy), asfloat(r1.zzzz), asfloat(r1.xxxx)));
                            r1.z = asuint((fxo_shader_fxo_precise_8371)).z;
                            precise float4 fxo_shader_fxo_precise_8545 = asfloat(r1.yyyy) * asfloat(r1.zzzz);
                            r1.z = asuint((fxo_shader_fxo_precise_8545)).z;
                            precise float4 fxo_shader_fxo_precise_8687 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                            r1.y = asuint((fxo_shader_fxo_precise_8687)).y;
                            r1.y = asuint((asuint(float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        }
                        else {
                            r1.y = asuint((asfloat(r1.xxxx))).y;
                        }
                        precise float4 fxo_shader_fxo_precise_9200 = (-asfloat(r0.zzzz)) + asfloat(r1.yyyy);
                        r1.z = asuint((fxo_shader_fxo_precise_9200)).z;
                        precise float4 fxo_shader_fxo_precise_9337 = asfloat(r1.zzzz) + float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy;
                        r1.z = asuint((fxo_shader_fxo_precise_9337)).z;
                        r1.w = asuint((asfloat((asfloat(r1.zzzz) < (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r1.wwww)).x) != 0u) {
                            discard;
                        }
                        precise float4 fxo_shader_fxo_precise_9739 = float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy + (1e-04f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_9739)).w;
                        r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
                        r1.z = asuint((min(asfloat(r1.wwww), asfloat(r1.zzzz)))).z;
                        precise float4 fxo_shader_fxo_precise_10089 = asfloat(r1.zzzz) / asfloat(r1.wwww);
                        r1.z = asuint((fxo_shader_fxo_precise_10089)).z;
                        precise float4 fxo_shader_fxo_precise_10225 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                        r1.z = asuint((fxo_shader_fxo_precise_10225)).z;
                        r1.xy = asuint((asfloat((asfloat(r0.zzzz) >= asfloat(r1.xyxx)) ? 0xffffffffu : 0u))).xy;
                        r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (1.0f).xxxx)).x;
                        r1.x = asuint((asuint(float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r1.zzzz) : asfloat(r1.xxxx))).x;
                        r0.w = (r1.xxxx & r1.yyyy).w;
                    }
                }
                else {
                    precise float4 fxo_shader_fxo_precise_10887 = asfloat(r0.xyxx) + v3.xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_10887)).xy;
                    precise float4 fxo_shader_fxo_precise_11008 = asfloat(r0.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).xxxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_11008)).xy;
                    r0.x = asuint((g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r0.xyxx).xy).xyzw)).x;
                    precise float4 fxo_shader_fxo_precise_11327 = (-asfloat(r0.zzzz)) + asfloat(r0.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_11327)).y;
                    precise float4 fxo_shader_fxo_precise_11458 = asfloat(r0.yyyy) + float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy;
                    r0.y = asuint((fxo_shader_fxo_precise_11458)).y;
                    r1.x = asuint((asfloat((asfloat(r0.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
                        discard;
                    }
                    r0.x = asuint((asfloat((asfloat(r0.zzzz) >= asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_11933 = float4(g_dissolveFactor, g_dissolveEdgeThreshold, g_dissolveUV1OffsetX, g_dissolveUV1OffsetY).yyyy + (1e-04f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_11933)).z;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_12269 = asfloat(r0.yyyy) / asfloat(r0.zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_12269)).y;
                    precise float4 fxo_shader_fxo_precise_12397 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_12397)).y;
                    r0.z = asuint((asuint(asfloat(r0.xxxx)) != 0u ? (0.0f).xxxx : (1.0f).xxxx)).z;
                    r0.y = asuint((asuint(float4(g_dissolveEdgeColorIntensity, asfloat((g_edgeGradient) ? 0xffffffffu : 0u), asfloat((g_MultiplyBlend) ? 0xffffffffu : 0u), asfloat((g_use2ndNoiseMap) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                    r0.w = (r0.yyyy & r0.xxxx).w;
                }
                r0.x = asuint((asfloat((asfloat(r0.wwww) < float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).zzzz) ? 0xffffffffu : 0u))).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    discard;
                }
                r0.x = asuint((dot(v2.xyzx.xyz, v2.xyzx.xyz).xxxx)).x;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_13255 = asfloat(r0.xxxx) * v2.xyxx;
                r0.xy = asuint((fxo_shader_fxo_precise_13255)).xy;
                uint fxo_shader_fxo_atomic_previous_13368;
                g_meshSamplesCounter.InterlockedAdd(asuint((0.0f).xxxx).x, asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_13368);
                r1.x = (fxo_shader_fxo_atomic_previous_13368.xxxx).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.x = asuint((tex2Dlod(MaskSampler, float4(v3.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).x;
                r0.x = asuint((asfloat((asfloat(r0.xxxx) < float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).zzzz) ? 0xffffffffu : 0u))).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    discard;
                }
                r0.xyzw = asuint((tex2Dlod(AlbedoSampler, float4(v3.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                r1.x = asuint((dot(v2.xyzx.xyz, v2.xyzx.xyz).xxxx)).x;
                r1.x = asuint((rsqrt(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3196 = asfloat(r1.xxxx) * v2.xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_3196)).xy;
                precise float4 fxo_shader_fxo_precise_3307 = asfloat(r0.xyzw) * float4(255.0f, 255.0f, 255.0f, 255.0f);
                r0.xyzw = asuint((fxo_shader_fxo_precise_3307)).xyzw;
                r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
                r0.yz = asuint((asfloat((asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u))) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u))) | ((asuint(asfloat(r0.yyzy)) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u))) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u)))))).yz;
                r0.x = asuint((asfloat((asuint(asfloat(r0.yyyy)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(24u)).xxxx) & 31u))) | ((asuint(asfloat(r0.xxxx)) << (asuint((asfloat(24u)).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(24u)).xxxx) & 31u)))))).x;
                r0.x = (r0.xxxx + r0.zzzz).x;
                r1.w = asuint((asfloat((asuint(asfloat(r0.xxxx)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u))) | ((asuint(asfloat(r0.wwww)) << (asuint((0.0f).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u)))))).w;
                uint fxo_shader_fxo_atomic_previous_5012;
                g_meshSamplesCounter.InterlockedAdd(asuint((0.0f).xxxx).x, asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_5012);
                r0.x = (fxo_shader_fxo_atomic_previous_5012.xxxx).x;
            }
            else {
                r0.x = asuint((tex2Dlod(MaskSampler, float4(v3.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).x;
                r0.x = asuint((asfloat((asfloat(r0.xxxx) < float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).zzzz) ? 0xffffffffu : 0u))).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    discard;
                }
                r0.x = asuint((dot(v2.xyzx.xyz, v2.xyzx.xyz).xxxx)).x;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3097 = asfloat(r0.xxxx) * v2.xyxx;
                r0.xy = asuint((fxo_shader_fxo_precise_3097)).xy;
                uint fxo_shader_fxo_atomic_previous_3208;
                g_meshSamplesCounter.InterlockedAdd(asuint((0.0f).xxxx).x, asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_3208);
                r1.x = (fxo_shader_fxo_atomic_previous_3208.xxxx).x;
            }
        }
    }
    else {
        if (fxo_selection0 == true) {
            r0.xyzw = asuint((tex2Dlod(AlbedoSampler, float4(v3.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r1.x = asuint((dot(v2.xyzx.xyz, v2.xyzx.xyz).xxxx)).x;
            r1.x = asuint((rsqrt(asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_2874 = asfloat(r1.xxxx) * v2.xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_2874)).xy;
            precise float4 fxo_shader_fxo_precise_2985 = asfloat(r0.xyzw) * float4(255.0f, 255.0f, 255.0f, 255.0f);
            r0.xyzw = asuint((fxo_shader_fxo_precise_2985)).xyzw;
            r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
            r0.yz = asuint((asfloat((asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u))) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u))) | ((asuint(asfloat(r0.yyzy)) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u))) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u)))))).yz;
            r0.x = asuint((asfloat((asuint(asfloat(r0.yyyy)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(24u)).xxxx) & 31u))) | ((asuint(asfloat(r0.xxxx)) << (asuint((asfloat(24u)).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(24u)).xxxx) & 31u)))))).x;
            r0.x = (r0.xxxx + r0.zzzz).x;
            r1.w = asuint((asfloat((asuint(asfloat(r0.xxxx)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u))) | ((asuint(asfloat(r0.wwww)) << (asuint((0.0f).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u)))))).w;
            uint fxo_shader_fxo_atomic_previous_4689;
            g_meshSamplesCounter.InterlockedAdd(asuint((0.0f).xxxx).x, asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_4689);
            r0.x = (fxo_shader_fxo_atomic_previous_4689.xxxx).x;
        }
        else {
            r0.x = asuint((dot(v2.xyzx.xyz, v2.xyzx.xyz).xxxx)).x;
            r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_2775 = asfloat(r0.xxxx) * v2.xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_2775)).xy;
            uint fxo_shader_fxo_atomic_previous_2886;
            g_meshSamplesCounter.InterlockedAdd(asuint((0.0f).xxxx).x, asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_2886);
            r1.x = (fxo_shader_fxo_atomic_previous_2886.xxxx).x;
        }
    }
    r2.xyz = asuint((v1.xyzx)).xyz;
    r2.w = asuint(((0.0f).xxxx)).w;
    if (fxo_selection0 == true) {
        g_meshSamples[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r2.xyzw)).x;
        g_meshSamples[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(asfloat(r2.xyzw)).y;
        g_meshSamples[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(asfloat(r2.xyzw)).z;
        g_meshSamples[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(asfloat(r2.xyzw)).w;
        r1.z = asuint(((0.0f).xxxx)).z;
        g_meshSamples[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u] = asuint(asfloat(r1.xyzw)).x;
        g_meshSamples[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u] = asuint(asfloat(r1.xyzw)).y;
        g_meshSamples[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u] = asuint(asfloat(r1.xyzw)).z;
        g_meshSamples[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u] = asuint(asfloat(r1.xyzw)).w;
    }
    else {
        g_meshSamples[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r2.xyzw)).x;
        g_meshSamples[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(asfloat(r2.xyzw)).y;
        g_meshSamples[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(asfloat(r2.xyzw)).z;
        g_meshSamples[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(asfloat(r2.xyzw)).w;
        r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        g_meshSamples[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u] = asuint(asfloat(r0.xyzw)).x;
        g_meshSamples[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u] = asuint(asfloat(r0.xyzw)).y;
        g_meshSamples[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u] = asuint(asfloat(r0.xyzw)).z;
        g_meshSamples[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u] = asuint(asfloat(r0.xyzw)).w;
    }
    return;
}

[maxvertexcount(3)]
void fxo_entry2(triangle fxo_geometry_input_2 vertices[3], inout TriangleStream<fxo_geometry_output_2> geometryStream)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    fxo_geometry_output_2 stageVertex;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xyz = vertices[0].field1;
    v1[1].xyz = vertices[1].field1;
    v1[2].xyz = vertices[2].field1;
    v2[0].xyz = vertices[0].field2;
    v2[1].xyz = vertices[1].field2;
    v2[2].xyz = vertices[2].field2;
    v3[0].xy = vertices[0].field3;
    v3[1].xy = vertices[1].field3;
    v3[2].xy = vertices[2].field3;

    precise float4 fxo_shader_fxo_precise_0 = (-v0[0].xyzx) + v0[1].xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_232 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_232)).xyz;
    precise float4 fxo_shader_fxo_precise_352 = (-v0[0].zxyz) + v0[2].zxyz;
    r1.xyz = asuint((fxo_shader_fxo_precise_352)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_588 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_588)).xyz;
    precise float4 fxo_shader_fxo_precise_708 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_708)).xyz;
    precise float4 fxo_shader_fxo_precise_828 = mad(asfloat(r0.zxyz), asfloat(r1.yzxy), (-asfloat(r2.xyzx)));
    r0.xyz = asuint((fxo_shader_fxo_precise_828)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_1098 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_1098)).xyz;
    precise float4 fxo_shader_fxo_precise_1220 = asfloat(r0.zxyz) * float4(0.0f, 0.0f, 1.0f, 0.0f);
    r1.xyz = asuint((fxo_shader_fxo_precise_1220)).xyz;
    precise float4 fxo_shader_fxo_precise_1352 = mad(asfloat(r0.xyzx), float4(1.0f, 0.0f, 0.0f, 0.0f), (-asfloat(r1.xyzx)));
    r1.xyz = asuint((fxo_shader_fxo_precise_1352)).xyz;
    r0.w = asuint((dot(asfloat(r1.xzxx).xy, asfloat(r1.xzxx).xy).xxxx)).w;
    r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
    r0.w = asuint((asfloat((asfloat(r0.wwww) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
    r1.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.0f, 0.0f, 1.0f, 0.0f) : asfloat(r1.xyzx))).xyz;
    r0.w = asuint((dot(asfloat(r1.xzxx).xy, asfloat(r1.xzxx).xy).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_1948 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_1948)).xyz;
    precise float4 fxo_shader_fxo_precise_2070 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_2070)).xyz;
    precise float4 fxo_shader_fxo_precise_2192 = mad(asfloat(r1.zxyz), asfloat(r0.yzxy), (-asfloat(r2.xyzx)));
    r0.xyz = asuint((fxo_shader_fxo_precise_2192)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_2464 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_2464)).xyz;
    r2.y = asuint((dot(v0[1].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).y;
    r3.x = asuint((dot(v0[0].zyzz.xy, asfloat(r1.xzxx).xy).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_2726 = asfloat(r2.yyyy) + asfloat(r3.xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_2726)).w;
    precise float4 fxo_shader_fxo_precise_2844 = asfloat(r0.wwww) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_2844)).w;
    r0.w = asuint((asfloat(uint4(asfloat(r0.wwww))))).w;
    r0.w = (r0.wwww * (747796405u).xxxx + (2891336453u).xxxx).w;
    r1.y = (r0.wwww >> ((28u).xxxx & 31u)).y;
    r1.y = (r1.yyyy + (4u).xxxx).y;
    r1.y = (r0.wwww >> (r1.yyyy & 31u)).y;
    r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) ^ asuint(asfloat(r1.yyyy))))).w;
    uint4 fxo_shader_fxo_mul_left_3329 = asuint(asfloat(r0.wwww));
    uint4 fxo_shader_fxo_mul_right_3329 = asuint((5.638329e-29f).xxxx);
    uint4 fxo_shader_fxo_mul_partial_low_3329 = (fxo_shader_fxo_mul_left_3329 & 0xffffu) * (fxo_shader_fxo_mul_right_3329 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_left_3329 = (fxo_shader_fxo_mul_left_3329 >> 16) * (fxo_shader_fxo_mul_right_3329 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_right_3329 = (fxo_shader_fxo_mul_left_3329 & 0xffffu) * (fxo_shader_fxo_mul_right_3329 >> 16);
    uint4 fxo_shader_fxo_mul_carry_3329 = (fxo_shader_fxo_mul_partial_low_3329 >> 16) + (fxo_shader_fxo_mul_partial_high_left_3329 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_3329 & 0xffffu);
    uint4 fxo_shader_fxo_mul_low_3329 = (fxo_shader_fxo_mul_partial_low_3329 & 0xffffu) | (fxo_shader_fxo_mul_carry_3329 << 16);
    uint4 fxo_shader_fxo_mul_high_3329 = (fxo_shader_fxo_mul_left_3329 >> 16) * (fxo_shader_fxo_mul_right_3329 >> 16) + (fxo_shader_fxo_mul_partial_high_left_3329 >> 16) + (fxo_shader_fxo_mul_partial_high_right_3329 >> 16) + (fxo_shader_fxo_mul_carry_3329 >> 16);
    fxo_shader_fxo_mul_high_3329 -= ((asint(fxo_shader_fxo_mul_left_3329) < 0) ? fxo_shader_fxo_mul_right_3329 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_3329) < 0) ? fxo_shader_fxo_mul_left_3329 : (0u).xxxx);
    r0.w = (fxo_shader_fxo_mul_low_3329).w;
    r1.y = (r0.wwww >> ((22u).xxxx & 31u)).y;
    r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) ^ asuint(asfloat(r1.yyyy))))).w;
    r0.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r0.w = (r0.wwww + (1065353216u).xxxx).w;
    precise float4 fxo_shader_fxo_precise_4639 = asfloat(r0.wwww) + (-1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_4639)).w;
    precise float4 fxo_shader_fxo_precise_4752 = mad(asfloat(r0.wwww), (0.1f).xxxx, (0.1f).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_4752)).w;
    r3.y = asuint((dot(v0[0].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).y;
    r0.y = asuint((dot(v0[2].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).y;
    r0.x = asuint((dot(v0[2].zyzz.xy, asfloat(r1.xzxx).xy).xxxx)).x;
    r2.x = asuint((dot(v0[1].zyzz.xy, asfloat(r1.xzxx).xy).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_5162 = asfloat(r2.xyxx) + (-asfloat(r3.xyxx));
    r1.xy = asuint((fxo_shader_fxo_precise_5162)).xy;
    precise float4 fxo_shader_fxo_precise_5285 = mad(asfloat(r0.wwww), asfloat(r1.xyxx), asfloat(r3.xyxx));
    r1.xy = asuint((fxo_shader_fxo_precise_5285)).xy;
    precise float4 fxo_shader_fxo_precise_5427 = (-asfloat(r3.xyxx)) + asfloat(r0.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_5427)).xy;
    precise float4 fxo_shader_fxo_precise_5550 = mad(asfloat(r0.wwww), asfloat(r0.xyxx), asfloat(r3.xyxx));
    r0.xy = asuint((fxo_shader_fxo_precise_5550)).xy;
    precise float4 fxo_shader_fxo_precise_5692 = asfloat(r1.xxxx) + asfloat(r3.yyyy);
    r2.x = asuint((fxo_shader_fxo_precise_5692)).x;
    r2.yz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yz;
    precise float4 fxo_shader_fxo_precise_5867 = asfloat(r0.xxxy) + asfloat(r2.xxxy);
    r0.zw = asuint((fxo_shader_fxo_precise_5867)).zw;
    precise float4 fxo_shader_fxo_precise_5987 = asfloat(r0.zzzw) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
    r0.zw = asuint((fxo_shader_fxo_precise_5987)).zw;
    r0.zw = asuint((asfloat(uint4(asfloat(r0.zzzw))))).zw;
    r0.zw = (r0.zzzw * uint4(0u, 0u, 1664525u, 1664525u) + uint4(0u, 0u, 1013904223u, 1013904223u)).zw;
    r2.x = (r0.wwww * (1664525u).xxxx + r0.zzzz).x;
    r2.y = (r2.xxxx * (1664525u).xxxx + r0.wwww).y;
    r0.zw = (r2.xxxy >> (uint4(0u, 0u, 16u, 16u) & 31u)).zw;
    r0.zw = asuint((asfloat(asuint(asfloat(r0.zzzw)) ^ asuint(asfloat(r2.xxxy))))).zw;
    r2.x = (r0.wwww * (1664525u).xxxx + r0.zzzz).x;
    r2.y = (r2.xxxx * (1664525u).xxxx + r0.wwww).y;
    r0.zw = (r2.xxxy >> (uint4(0u, 0u, 16u, 16u) & 31u)).zw;
    r0.zw = asuint((asfloat(asuint(asfloat(r0.zzzw)) ^ asuint(asfloat(r2.xxxy))))).zw;
    r0.zw = (r0.zzzw >> (uint4(0u, 0u, 9u, 9u) & 31u)).zw;
    r0.zw = (r0.zzzw + uint4(0u, 0u, 1065353216u, 1065353216u)).zw;
    precise float4 fxo_shader_fxo_precise_6936 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -1.0f, -1.0f);
    r0.zw = asuint((fxo_shader_fxo_precise_6936)).zw;
    precise float4 fxo_shader_fxo_precise_7070 = asfloat(r0.zzzw) * float4(0.0f, 0.0f, 0.1f, 0.1f);
    r0.zw = asuint((fxo_shader_fxo_precise_7070)).zw;
    precise float4 fxo_shader_fxo_precise_7204 = mad(asfloat(r1.xxxy), float4(0.0f, 0.0f, 2.0f, 2.0f), asfloat(r3.xxxy));
    r1.zw = asuint((fxo_shader_fxo_precise_7204)).zw;
    precise float4 fxo_shader_fxo_precise_7360 = mad(asfloat(r1.zzzw), float4(0.0f, 0.0f, 0.33333334f, 0.33333334f), asfloat(r0.zzzw));
    r0.zw = asuint((fxo_shader_fxo_precise_7360)).zw;
    precise float4 fxo_shader_fxo_precise_7516 = (-asfloat(r0.zwzz)) + asfloat(r3.xyxx);
    r2.xy = asuint((fxo_shader_fxo_precise_7516)).xy;
    precise float4 fxo_shader_fxo_precise_7639 = (-asfloat(r0.zwzz)) + asfloat(r0.xyxx);
    r3.xy = asuint((fxo_shader_fxo_precise_7639)).xy;
    precise float4 fxo_shader_fxo_precise_7762 = (-asfloat(r0.zwzz)) + asfloat(r1.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_7762)).xy;
    precise float4 fxo_shader_fxo_precise_7885 = asfloat(r2.yyyy) + asfloat(r3.xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_7885)).w;
    precise float4 fxo_shader_fxo_precise_8003 = asfloat(r0.wwww) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_8003)).w;
    r0.w = asuint((asfloat(uint4(asfloat(r0.wwww))))).w;
    r0.w = (r0.wwww * (747796405u).xxxx + (2891336453u).xxxx).w;
    r1.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
    r1.x = (r1.xxxx + (4u).xxxx).x;
    r1.x = (r0.wwww >> (r1.xxxx & 31u)).x;
    r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) ^ asuint(asfloat(r1.xxxx))))).w;
    uint4 fxo_shader_fxo_mul_left_8488 = asuint(asfloat(r0.wwww));
    uint4 fxo_shader_fxo_mul_right_8488 = asuint((5.638329e-29f).xxxx);
    uint4 fxo_shader_fxo_mul_partial_low_8488 = (fxo_shader_fxo_mul_left_8488 & 0xffffu) * (fxo_shader_fxo_mul_right_8488 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_left_8488 = (fxo_shader_fxo_mul_left_8488 >> 16) * (fxo_shader_fxo_mul_right_8488 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_right_8488 = (fxo_shader_fxo_mul_left_8488 & 0xffffu) * (fxo_shader_fxo_mul_right_8488 >> 16);
    uint4 fxo_shader_fxo_mul_carry_8488 = (fxo_shader_fxo_mul_partial_low_8488 >> 16) + (fxo_shader_fxo_mul_partial_high_left_8488 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_8488 & 0xffffu);
    uint4 fxo_shader_fxo_mul_low_8488 = (fxo_shader_fxo_mul_partial_low_8488 & 0xffffu) | (fxo_shader_fxo_mul_carry_8488 << 16);
    uint4 fxo_shader_fxo_mul_high_8488 = (fxo_shader_fxo_mul_left_8488 >> 16) * (fxo_shader_fxo_mul_right_8488 >> 16) + (fxo_shader_fxo_mul_partial_high_left_8488 >> 16) + (fxo_shader_fxo_mul_partial_high_right_8488 >> 16) + (fxo_shader_fxo_mul_carry_8488 >> 16);
    fxo_shader_fxo_mul_high_8488 -= ((asint(fxo_shader_fxo_mul_left_8488) < 0) ? fxo_shader_fxo_mul_right_8488 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_8488) < 0) ? fxo_shader_fxo_mul_left_8488 : (0u).xxxx);
    r0.w = (fxo_shader_fxo_mul_low_8488).w;
    r1.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
    r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) ^ asuint(asfloat(r1.xxxx))))).w;
    r0.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r0.w = (r0.wwww + (1065353216u).xxxx).w;
    precise float4 fxo_shader_fxo_precise_9798 = asfloat(r0.wwww) + (-1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_9798)).w;
    precise float4 fxo_shader_fxo_precise_9911 = asfloat(r0.wwww) * (0.05f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_9911)).w;
    r1.x = asuint((sin(asfloat(r0.wwww)))).x;
    r4.x = asuint((cos(asfloat(r0.wwww)))).x;
    precise float4 fxo_shader_fxo_precise_10116 = asfloat(r1.xxxx) * float4(0.0f, 1.0f, 1.0f, 0.0f);
    r5.xyzw = asuint((fxo_shader_fxo_precise_10116)).xyzw;
    precise float4 fxo_shader_fxo_precise_10256 = asfloat(r2.xyzx) * asfloat(r5.xyzw);
    r6.xyzw = asuint((fxo_shader_fxo_precise_10256)).xyzw;
    precise float4 fxo_shader_fxo_precise_10382 = mad(asfloat(r5.wzzw), asfloat(r2.yzxy), (-asfloat(r6.xyzw)));
    r5.xyzw = asuint((fxo_shader_fxo_precise_10382)).xyzw;
    precise float4 fxo_shader_fxo_precise_10533 = mad(asfloat(r4.xxxx), asfloat(r2.zxyz), asfloat(r5.xyzw));
    r5.xyzw = asuint((fxo_shader_fxo_precise_10533)).xyzw;
    precise float4 fxo_shader_fxo_precise_10681 = asfloat(r1.xxxx) * float4(0.0f, 1.0f, 1.0f, 0.0f);
    r1.xyzw = asuint((fxo_shader_fxo_precise_10681)).xyzw;
    precise float4 fxo_shader_fxo_precise_10821 = asfloat(r5.zzwz) * asfloat(r1.zzwz);
    r4.yz = asuint((fxo_shader_fxo_precise_10821)).yz;
    precise float4 fxo_shader_fxo_precise_10943 = mad(asfloat(r1.wwzw), asfloat(r5.xxyx), (-asfloat(r4.yyzy)));
    r4.yz = asuint((fxo_shader_fxo_precise_10943)).yz;
    precise float4 fxo_shader_fxo_precise_11090 = asfloat(r4.yzyy) * float4(2.0f, 2.0f, 0.0f, 0.0f);
    r5.xy = asuint((fxo_shader_fxo_precise_11090)).xy;
    r5.z = asuint(((0.0f).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_11262 = asfloat(r2.xyzx) + asfloat(r5.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_11262)).xyz;
    precise float4 fxo_shader_fxo_precise_11386 = asfloat(r2.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).wwww;
    r2.xy = asuint((fxo_shader_fxo_precise_11386)).xy;
    o0.xy = (asfloat(r2.xyxx)).xy;
    o0.z = (asfloat(r2.zzzz)).z;
    o0.w = (v0[0].wwww).w;
    o1.xyz = (v1[0].xyzx).xyz;
    o2.xyz = (v2[0].xyzx).xyz;
    o3.xy = (v3[0].xyxx).xy;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyz;
    stageVertex.field2 = o2.xyz;
    stageVertex.field3 = o3.xy;
    geometryStream.Append(stageVertex);
    r0.z = asuint(((0.0f).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_11974 = asfloat(r0.xyzx) * asfloat(r1.wzww);
    r2.xyzw = asuint((fxo_shader_fxo_precise_11974)).xyzw;
    precise float4 fxo_shader_fxo_precise_12100 = mad(asfloat(r1.wwzw), asfloat(r0.yzxy), (-asfloat(r2.xyzw)));
    r2.xyzw = asuint((fxo_shader_fxo_precise_12100)).xyzw;
    precise float4 fxo_shader_fxo_precise_12251 = mad(asfloat(r4.xxxx), asfloat(r0.zxyz), asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_12251)).xyzw;
    precise float4 fxo_shader_fxo_precise_12399 = asfloat(r1.zzzw) * asfloat(r2.zzzw);
    r2.zw = asuint((fxo_shader_fxo_precise_12399)).zw;
    precise float4 fxo_shader_fxo_precise_12521 = mad(asfloat(r1.wzww), asfloat(r2.xyxx), (-asfloat(r2.zwzz)));
    r2.xy = asuint((fxo_shader_fxo_precise_12521)).xy;
    precise float4 fxo_shader_fxo_precise_12668 = asfloat(r2.xyxx) * float4(2.0f, 2.0f, 0.0f, 0.0f);
    r2.xy = asuint((fxo_shader_fxo_precise_12668)).xy;
    r2.z = asuint(((0.0f).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_12840 = asfloat(r0.xyzx) + asfloat(r2.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_12840)).xyz;
    precise float4 fxo_shader_fxo_precise_12964 = asfloat(r0.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).wwww;
    r0.xy = asuint((fxo_shader_fxo_precise_12964)).xy;
    o0.xy = (asfloat(r0.xyxx)).xy;
    o0.z = (asfloat(r0.zzzz)).z;
    o0.w = (v0[1].wwww).w;
    o1.xyz = (v1[1].xyzx).xyz;
    o2.xyz = (v2[1].xyzx).xyz;
    o3.xy = (v3[1].xyxx).xy;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyz;
    stageVertex.field2 = o2.xyz;
    stageVertex.field3 = o3.xy;
    geometryStream.Append(stageVertex);
    r3.z = asuint(((0.0f).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_13552 = asfloat(r3.xyzx) * asfloat(r1.wzww);
    r0.xyzw = asuint((fxo_shader_fxo_precise_13552)).xyzw;
    precise float4 fxo_shader_fxo_precise_13678 = mad(asfloat(r1.wwzw), asfloat(r3.yzxy), (-asfloat(r0.xyzw)));
    r0.xyzw = asuint((fxo_shader_fxo_precise_13678)).xyzw;
    precise float4 fxo_shader_fxo_precise_13829 = mad(asfloat(r4.xxxx), asfloat(r3.zxyz), asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_13829)).xyzw;
    precise float4 fxo_shader_fxo_precise_13977 = asfloat(r0.zzzw) * asfloat(r1.zzzw);
    r0.zw = asuint((fxo_shader_fxo_precise_13977)).zw;
    precise float4 fxo_shader_fxo_precise_14099 = mad(asfloat(r1.xyxx), asfloat(r0.xyxx), (-asfloat(r0.zwzz)));
    r0.xy = asuint((fxo_shader_fxo_precise_14099)).xy;
    precise float4 fxo_shader_fxo_precise_14246 = asfloat(r0.xyxx) * float4(2.0f, 2.0f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_14246)).xy;
    r0.z = asuint(((0.0f).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_14418 = asfloat(r0.xyzx) + asfloat(r3.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_14418)).xyz;
    precise float4 fxo_shader_fxo_precise_14542 = asfloat(r0.xyxx) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).wwww;
    r0.xy = asuint((fxo_shader_fxo_precise_14542)).xy;
    o0.xy = (asfloat(r0.xyxx)).xy;
    o0.z = (asfloat(r0.zzzz)).z;
    o0.w = (v0[2].wwww).w;
    o1.xyz = (v1[2].xyzx).xyz;
    o2.xyz = (v2[2].xyzx).xyz;
    o3.xy = (v3[2].xyxx).xy;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyz;
    stageVertex.field2 = o2.xyz;
    stageVertex.field3 = o3.xy;
    geometryStream.Append(stageVertex);
    geometryStream.RestartStrip();
    return;
}

VS_OUTPUT fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xy = input.texcoord1;

    o0.zw = (float4(0.0f, 0.0f, 0.5f, 1.0f)).zw;
    r0.xy = asuint((asuint(float4(asfloat((g_useSecondUVSet) ? 0xffffffffu : 0u), g_lifeTimeParticle, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u)).xxxx) != 0u ? v3.xyxx : v2.xyxx)).xy;
    o0.xy = (asfloat(r0.xyxx)).xy;
    o3.xy = (asfloat(r0.xyxx)).xy;
    o1.xyz = (v0.xyzx).xyz;
    r0.xy = asuint((asfloat((asuint(v1.xxxx) >> (asuint(float4(asfloat(8u), asfloat(16u), 0.0f, 0.0f)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), 0.0f, 0.0f)), 32u) != 0u)))))).xy;
    r0.yz = asuint((float4(r0.xxyx))).yz;
    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
    r0.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_758 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    o2.xyz = (fxo_shader_fxo_precise_758).xyz;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    output.normal0 = o2.xyz;
    output.texcoord1 = o3.xy;
    return output;
}

void fxo_entry4(VS_OUTPUT input)
{
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xyz = input.normal0;
    v3.xy = input.texcoord1;

    g_maxMeshSamplesCounter.InterlockedAdd(asuint((0.0f).xxxx).x, asuint((asfloat(1u)).xxxx).x);
    return;
}

[numthreads(1, 1, 1)]
void fxo_entry5()
{

    g_targetToClean.Store(asuint((0.0f).xxxx).x + 0u, asuint((0.0f).xxxx).x);
    return;
}

technique COLLECT_MESH_SAMPLES_UNIFORMLY_KERNEL < int dispatchOrderAttribute = 30; >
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
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ((g_writeGBufferVelocity) ? ALL : NONE);
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_useAlbedoTexture, g_useMaskDissolve, g_useMaskTexture);
        GeometryShader = compile gs_5_0 fxo_entry2();
    }
}

technique COLLECT_MESH_SAMPLES_USING_UV_SET_KERNEL < int dispatchOrderAttribute = 30; >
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
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ((g_writeGBufferVelocity) ? ALL : NONE);
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry1(g_useAlbedoTexture, g_useMaskDissolve, g_useMaskTexture);
    }
}

technique COUNT_MESH_SAMPLES_UNIFORMLY_KERNEL < int dispatchOrderAttribute = 30; >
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
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ((g_writeGBufferVelocity) ? ALL : NONE);
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry4();
        GeometryShader = compile gs_5_0 fxo_entry2();
    }
}

technique COUNT_MESH_SAMPLES_USING_UV_SET_KERNEL < int dispatchOrderAttribute = 30; >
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
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ((g_writeGBufferVelocity) ? ALL : NONE);
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry4();
    }
}

technique ClearCounter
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
        ComputeShader = compile cs_5_0 fxo_entry5();
    }
}

