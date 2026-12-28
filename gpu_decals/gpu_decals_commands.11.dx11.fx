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
uint g_commandsCount;
uint g_gpuDecalsBlockCapacity;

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

struct DecalCommand
{
    uint decalIdx;
    uint mask;
};

struct GpuDecalsAnimationParams
{
    uint2 grid;
    float duration;
    uint count;
};

struct AnimationCommand
{
    DecalCommand fxo_super;
    GpuDecalsAnimationParams animation;
};

struct GpuDecalsAtlasParams
{
    float4 albedoTC;
    float4 normalTC;
    float4 glossMetallicTC;
    float4 emissiveTC;
    float4 temperatureTC;
};

struct AtlasCommand
{
    DecalCommand fxo_super;
    GpuDecalsAtlasParams atlas;
};

struct ReceiverCommand
{
    uint blockIdx;
};

struct ClearCommand
{
    ReceiverCommand fxo_super;
};

struct GpuDecalsEmissionParams
{
    float power;
    float attenuationFactor;
    uint gradientIdx;
};

struct EmissionCommand
{
    DecalCommand fxo_super;
    GpuDecalsEmissionParams emission;
};

struct GpuDecalsTransformParams
{
    float4 position;
    float4 rotation;
    float4 scale;
};

struct EnableCommand
{
    ReceiverCommand fxo_super;
    bool enable;
    GpuDecalsTransformParams transform;
};

struct GpuDecalsGeneralParams
{
    uint mask;
    uint sortOrder;
    float cutoff;
    uint tintColor;
    float lifetime;
};

struct GeneralCommand
{
    DecalCommand fxo_super;
    GpuDecalsGeneralParams general;
};

struct GpuDecalsParallaxParams
{
    float amplitude;
    float offset;
};

struct ParallaxCommand
{
    DecalCommand fxo_super;
    GpuDecalsParallaxParams parallax;
};

struct ReceiverTransformCommand
{
    ReceiverCommand fxo_super;
    GpuDecalsTransformParams transform;
};

struct RemoveCommand
{
    DecalCommand fxo_super;
};

struct SpawnCommand
{
    DecalCommand fxo_super;
    GpuDecalsAtlasParams atlas;
    GpuDecalsGeneralParams general;
    GpuDecalsParallaxParams parallax;
    GpuDecalsTransformParams transform;
    GpuDecalsEmissionParams emission;
    GpuDecalsAnimationParams animation;
};

struct TransformCommand
{
    DecalCommand fxo_super;
    GpuDecalsTransformParams transform;
};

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
StructuredBuffer<ClearCommand> g_clearCommands;
StructuredBuffer<EnableCommand> g_enableCommands;
StructuredBuffer<ReceiverTransformCommand> g_receiverTransformCommands;
StructuredBuffer<SpawnCommand> g_spawnCommands;
StructuredBuffer<RemoveCommand> g_removeCommands;
StructuredBuffer<AtlasCommand> g_atlasCommands;
StructuredBuffer<GeneralCommand> g_generalCommands;
StructuredBuffer<ParallaxCommand> g_parallaxCommands;
StructuredBuffer<EmissionCommand> g_emissionCommands;
StructuredBuffer<AnimationCommand> g_animationCommands;
StructuredBuffer<TransformCommand> g_transformCommands;
struct fxo_structured_element_56 { uint words[14]; };
RWStructuredBuffer<fxo_structured_element_56> g_gpuDecalsReceivers;
struct fxo_structured_element_80 { uint words[20]; };
RWStructuredBuffer<fxo_structured_element_80> g_gpuDecalsAtlasBuffer;
struct fxo_structured_element_20 { uint words[5]; };
RWStructuredBuffer<fxo_structured_element_20> g_gpuDecalsGeneralBuffer;
struct fxo_structured_element_8 { uint words[2]; };
RWStructuredBuffer<fxo_structured_element_8> g_gpuDecalsParallaxBuffer;
struct fxo_structured_element_12 { uint words[3]; };
RWStructuredBuffer<fxo_structured_element_12> g_gpuDecalsEmissionBuffer;
struct fxo_structured_element_16 { uint words[4]; };
RWStructuredBuffer<fxo_structured_element_16> g_gpuDecalsAnimationBuffer;
struct fxo_structured_element_48 { uint words[12]; };
RWStructuredBuffer<fxo_structured_element_48> g_gpuDecalsTransformBuffer;
RWStructuredBuffer<fxo_structured_element_48> g_gpuDecalsLocalTransformBuffer;

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint decalIdx = g_animationCommands[dispatchThreadID.x].fxo_super.decalIdx;
        uint2 grid = g_animationCommands[dispatchThreadID.x].animation.grid;
        uint gpuDecalsGeneralBufferValue = g_gpuDecalsGeneralBuffer[decalIdx].words[0];

        g_gpuDecalsGeneralBuffer[decalIdx].words[0] = (g_animationCommands[dispatchThreadID.x].fxo_super.mask
            & 0x1f00000u) + (gpuDecalsGeneralBufferValue & 0xfe0fffffu);
        g_gpuDecalsAnimationBuffer[decalIdx].words[0] = grid.x;
        g_gpuDecalsAnimationBuffer[decalIdx].words[1] = grid.y;
        g_gpuDecalsAnimationBuffer[decalIdx].words[2] = asuint(g_animationCommands[dispatchThreadID.x].animation.duration);
        g_gpuDecalsAnimationBuffer[decalIdx].words[3] = g_animationCommands[dispatchThreadID.x].animation.count;
    }
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint decalIdx = g_atlasCommands[dispatchThreadID.x].fxo_super.decalIdx;
        float4 albedoTC = g_atlasCommands[dispatchThreadID.x].atlas.albedoTC;
        float4 normalTC = g_atlasCommands[dispatchThreadID.x].atlas.normalTC;
        float4 glossMetallicTC = g_atlasCommands[dispatchThreadID.x].atlas.glossMetallicTC;
        float4 emissiveTC = g_atlasCommands[dispatchThreadID.x].atlas.emissiveTC;
        float4 temperatureTC = g_atlasCommands[dispatchThreadID.x].atlas.temperatureTC;

        g_gpuDecalsAtlasBuffer[decalIdx].words[0] = asuint(albedoTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[1] = asuint(albedoTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[2] = asuint(albedoTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[3] = asuint(albedoTC.w);
        g_gpuDecalsAtlasBuffer[decalIdx].words[4] = asuint(normalTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[5] = asuint(normalTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[6] = asuint(normalTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[7] = asuint(normalTC.w);
        g_gpuDecalsAtlasBuffer[decalIdx].words[8] = asuint(glossMetallicTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[9] = asuint(glossMetallicTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[10] = asuint(glossMetallicTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[11] = asuint(glossMetallicTC.w);
        g_gpuDecalsAtlasBuffer[decalIdx].words[12] = asuint(emissiveTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[13] = asuint(emissiveTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[14] = asuint(emissiveTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[15] = asuint(emissiveTC.w);
        g_gpuDecalsAtlasBuffer[decalIdx].words[16] = asuint(temperatureTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[17] = asuint(temperatureTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[18] = asuint(temperatureTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[19] = asuint(temperatureTC.w);
    }
}

[numthreads(64, 16, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint blockIdx = g_clearCommands[dispatchThreadID.x].fxo_super.blockIdx;

        g_gpuDecalsReceivers[blockIdx].words[0] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[2] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[3] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[4] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[5] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[6] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[7] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[8] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[9] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[10] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[11] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[12] = 0u;
        g_gpuDecalsReceivers[blockIdx].words[13] = 0u;

        [loop]
        for (uint index = dispatchThreadID.y; index < g_gpuDecalsBlockCapacity; index += 16u)
        {
            uint value = blockIdx * g_gpuDecalsBlockCapacity + index;

            g_gpuDecalsAtlasBuffer[value].words[0] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[1] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[2] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[3] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[4] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[5] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[6] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[7] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[8] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[9] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[10] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[11] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[12] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[13] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[14] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[15] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[16] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[17] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[18] = 0u;
            g_gpuDecalsAtlasBuffer[value].words[19] = 0u;
            g_gpuDecalsGeneralBuffer[value].words[0] = 0u;
            g_gpuDecalsGeneralBuffer[value].words[1] = 0u;
            g_gpuDecalsGeneralBuffer[value].words[2] = 0u;
            g_gpuDecalsGeneralBuffer[value].words[3] = 0u;
            g_gpuDecalsGeneralBuffer[value].words[4] = 0u;
            g_gpuDecalsTransformBuffer[value].words[0] = 0u;
            g_gpuDecalsTransformBuffer[value].words[1] = 0u;
            g_gpuDecalsTransformBuffer[value].words[2] = 0u;
            g_gpuDecalsTransformBuffer[value].words[3] = 0u;
            g_gpuDecalsTransformBuffer[value].words[4] = 0u;
            g_gpuDecalsTransformBuffer[value].words[5] = 0u;
            g_gpuDecalsTransformBuffer[value].words[6] = 0u;
            g_gpuDecalsTransformBuffer[value].words[7] = 0u;
            g_gpuDecalsTransformBuffer[value].words[8] = 0u;
            g_gpuDecalsTransformBuffer[value].words[9] = 0u;
            g_gpuDecalsTransformBuffer[value].words[10] = 0u;
            g_gpuDecalsTransformBuffer[value].words[11] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[0] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[1] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[2] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[3] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[4] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[5] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[6] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[7] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[8] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[9] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[10] = 0u;
            g_gpuDecalsLocalTransformBuffer[value].words[11] = 0u;
            g_gpuDecalsEmissionBuffer[value].words[0] = 0u;
            g_gpuDecalsEmissionBuffer[value].words[1] = 0u;
            g_gpuDecalsEmissionBuffer[value].words[2] = 0u;
            g_gpuDecalsAnimationBuffer[value].words[0] = 0u;
            g_gpuDecalsAnimationBuffer[value].words[1] = 0u;
            g_gpuDecalsAnimationBuffer[value].words[2] = 0u;
            g_gpuDecalsAnimationBuffer[value].words[3] = 0u;
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint decalIdx = g_emissionCommands[dispatchThreadID.x].fxo_super.decalIdx;
        uint gpuDecalsGeneralBufferValue = g_gpuDecalsGeneralBuffer[decalIdx].words[0];

        g_gpuDecalsGeneralBuffer[decalIdx].words[0] = (g_emissionCommands[dispatchThreadID.x].fxo_super.mask
            & 0xc0000u) + (gpuDecalsGeneralBufferValue & 0xfff3ffffu);
        g_gpuDecalsEmissionBuffer[decalIdx].words[0] = asuint(g_emissionCommands[dispatchThreadID.x].emission.power);
        g_gpuDecalsEmissionBuffer[decalIdx].words[1] = asuint(g_emissionCommands[dispatchThreadID.x].emission.attenuationFactor);
        g_gpuDecalsEmissionBuffer[decalIdx].words[2] = g_emissionCommands[dispatchThreadID.x].emission.gradientIdx;
    }
}

[numthreads(64, 1, 1)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint blockIdx = g_enableCommands[dispatchThreadID.x].fxo_super.blockIdx;
        float2 position = g_enableCommands[dispatchThreadID.x].transform.position.xy;
        float2 rotation = g_enableCommands[dispatchThreadID.x].transform.rotation.xy;
        float2 position1 = g_enableCommands[dispatchThreadID.x].transform.position.zw;
        float2 scale = g_enableCommands[dispatchThreadID.x].transform.scale.xy;
        float2 rotation1 = g_enableCommands[dispatchThreadID.x].transform.rotation.zw;
        float2 scale1 = g_enableCommands[dispatchThreadID.x].transform.scale.zw;

        g_gpuDecalsReceivers[blockIdx].words[1] = g_enableCommands[dispatchThreadID.x].enable ? 1u : 0u;
        g_gpuDecalsReceivers[blockIdx].words[2] = asuint(position.x);
        g_gpuDecalsReceivers[blockIdx].words[3] = asuint(position.y);
        g_gpuDecalsReceivers[blockIdx].words[4] = asuint(position1.x);
        g_gpuDecalsReceivers[blockIdx].words[5] = asuint(position1.y);
        g_gpuDecalsReceivers[blockIdx].words[6] = asuint(rotation.x);
        g_gpuDecalsReceivers[blockIdx].words[7] = asuint(rotation.y);
        g_gpuDecalsReceivers[blockIdx].words[8] = asuint(rotation1.x);
        g_gpuDecalsReceivers[blockIdx].words[9] = asuint(rotation1.y);
        g_gpuDecalsReceivers[blockIdx].words[10] = asuint(scale.x);
        g_gpuDecalsReceivers[blockIdx].words[11] = asuint(scale.y);
        g_gpuDecalsReceivers[blockIdx].words[12] = asuint(scale1.x);
        g_gpuDecalsReceivers[blockIdx].words[13] = asuint(scale1.y);
    }
}

[numthreads(64, 1, 1)]
void fxo_entry5(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint decalIdx = g_generalCommands[dispatchThreadID.x].fxo_super.decalIdx;
        uint gpuDecalsGeneralBufferValue = g_gpuDecalsGeneralBuffer[decalIdx].words[0];

        g_gpuDecalsGeneralBuffer[decalIdx].words[1] = g_generalCommands[dispatchThreadID.x].general.sortOrder;
        g_gpuDecalsGeneralBuffer[decalIdx].words[2] = asuint(g_generalCommands[dispatchThreadID.x].general.cutoff);
        g_gpuDecalsGeneralBuffer[decalIdx].words[3] = g_generalCommands[dispatchThreadID.x].general.tintColor;
        g_gpuDecalsGeneralBuffer[decalIdx].words[4] = asuint(g_generalCommands[dispatchThreadID.x].general.lifetime);
        g_gpuDecalsGeneralBuffer[decalIdx].words[0] = (g_generalCommands[dispatchThreadID.x].fxo_super.mask
            & 0x2010000u) + (gpuDecalsGeneralBufferValue & 0xfdfeffffu);
    }
}

[numthreads(64, 1, 1)]
void fxo_entry6(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint decalIdx = g_parallaxCommands[dispatchThreadID.x].fxo_super.decalIdx;
        uint gpuDecalsGeneralBufferValue = g_gpuDecalsGeneralBuffer[decalIdx].words[0];

        g_gpuDecalsGeneralBuffer[decalIdx].words[0] = (g_parallaxCommands[dispatchThreadID.x].fxo_super.mask
            & 0x20000u) + (gpuDecalsGeneralBufferValue & 0xfffdffffu);
        g_gpuDecalsParallaxBuffer[decalIdx].words[0] = asuint(g_parallaxCommands[dispatchThreadID.x].parallax.amplitude);
        g_gpuDecalsParallaxBuffer[decalIdx].words[1] = asuint(g_parallaxCommands[dispatchThreadID.x].parallax.offset);
    }
}

[numthreads(64, 16, 1)]
void fxo_entry7(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint blockIdx = g_receiverTransformCommands[dispatchThreadID.x].fxo_super.blockIdx;
        float3 position = g_receiverTransformCommands[dispatchThreadID.x].transform.position.xyz;
        float3 rotation = g_receiverTransformCommands[dispatchThreadID.x].transform.rotation.xyz;
        float3 scale = g_receiverTransformCommands[dispatchThreadID.x].transform.scale.xyz;

        g_gpuDecalsReceivers[blockIdx].words[2] = asuint(position.x);
        g_gpuDecalsReceivers[blockIdx].words[3] = asuint(position.y);
        g_gpuDecalsReceivers[blockIdx].words[4] = asuint(position.z);
        g_gpuDecalsReceivers[blockIdx].words[5] = asuint(g_receiverTransformCommands[dispatchThreadID.x].transform.position.w);
        g_gpuDecalsReceivers[blockIdx].words[6] = asuint(rotation.x);
        g_gpuDecalsReceivers[blockIdx].words[7] = asuint(rotation.y);
        g_gpuDecalsReceivers[blockIdx].words[8] = asuint(rotation.z);
        g_gpuDecalsReceivers[blockIdx].words[9] = asuint(g_receiverTransformCommands[dispatchThreadID.x].transform.rotation.w);
        g_gpuDecalsReceivers[blockIdx].words[10] = asuint(scale.x);
        g_gpuDecalsReceivers[blockIdx].words[11] = asuint(scale.y);
        g_gpuDecalsReceivers[blockIdx].words[12] = asuint(scale.z);
        g_gpuDecalsReceivers[blockIdx].words[13] = asuint(g_receiverTransformCommands[dispatchThreadID.x].transform.scale.w);
    }
}

[numthreads(64, 1, 1)]
void fxo_entry8(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint decalIdx = g_removeCommands[dispatchThreadID.x].fxo_super.decalIdx;

        InterlockedAdd(g_gpuDecalsReceivers[decalIdx / g_gpuDecalsBlockCapacity].words[0], 0xffffffffu);
        g_gpuDecalsAtlasBuffer[decalIdx].words[0] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[1] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[2] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[3] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[4] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[5] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[6] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[7] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[8] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[9] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[10] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[11] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[12] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[13] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[14] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[15] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[16] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[17] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[18] = 0u;
        g_gpuDecalsAtlasBuffer[decalIdx].words[19] = 0u;
        g_gpuDecalsGeneralBuffer[decalIdx].words[0] = 0u;
        g_gpuDecalsGeneralBuffer[decalIdx].words[1] = 0u;
        g_gpuDecalsGeneralBuffer[decalIdx].words[2] = 0u;
        g_gpuDecalsGeneralBuffer[decalIdx].words[3] = 0u;
        g_gpuDecalsGeneralBuffer[decalIdx].words[4] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[0] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[1] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[2] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[3] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[4] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[5] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[6] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[7] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[8] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[9] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[10] = 0u;
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[11] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[0] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[1] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[2] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[3] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[4] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[5] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[6] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[7] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[8] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[9] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[10] = 0u;
        g_gpuDecalsTransformBuffer[decalIdx].words[11] = 0u;
        g_gpuDecalsEmissionBuffer[decalIdx].words[0] = 0u;
        g_gpuDecalsEmissionBuffer[decalIdx].words[1] = 0u;
        g_gpuDecalsEmissionBuffer[decalIdx].words[2] = 0u;
        g_gpuDecalsAnimationBuffer[decalIdx].words[0] = 0u;
        g_gpuDecalsAnimationBuffer[decalIdx].words[1] = 0u;
        g_gpuDecalsAnimationBuffer[decalIdx].words[2] = 0u;
        g_gpuDecalsAnimationBuffer[decalIdx].words[3] = 0u;
    }
}

[numthreads(64, 1, 1)]
void fxo_entry9(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint decalIdx = g_spawnCommands[dispatchThreadID.x].fxo_super.decalIdx;
        float4 albedoTC = g_spawnCommands[dispatchThreadID.x].atlas.albedoTC;
        float4 normalTC = g_spawnCommands[dispatchThreadID.x].atlas.normalTC;
        float4 glossMetallicTC = g_spawnCommands[dispatchThreadID.x].atlas.glossMetallicTC;
        float4 emissiveTC = g_spawnCommands[dispatchThreadID.x].atlas.emissiveTC;
        float4 temperatureTC = g_spawnCommands[dispatchThreadID.x].atlas.temperatureTC;
        float3 position = g_spawnCommands[dispatchThreadID.x].transform.position.yzw;
        float3 rotation = g_spawnCommands[dispatchThreadID.x].transform.rotation.yzw;
        float3 scale = g_spawnCommands[dispatchThreadID.x].transform.scale.yzw;
        uint2 grid = g_spawnCommands[dispatchThreadID.x].animation.grid;

        InterlockedAdd(g_gpuDecalsReceivers[decalIdx / g_gpuDecalsBlockCapacity].words[0], 1u);
        g_gpuDecalsAtlasBuffer[decalIdx].words[0] = asuint(albedoTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[1] = asuint(albedoTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[2] = asuint(albedoTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[3] = asuint(albedoTC.w);
        g_gpuDecalsAtlasBuffer[decalIdx].words[4] = asuint(normalTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[5] = asuint(normalTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[6] = asuint(normalTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[7] = asuint(normalTC.w);
        g_gpuDecalsAtlasBuffer[decalIdx].words[8] = asuint(glossMetallicTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[9] = asuint(glossMetallicTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[10] = asuint(glossMetallicTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[11] = asuint(glossMetallicTC.w);
        g_gpuDecalsAtlasBuffer[decalIdx].words[12] = asuint(emissiveTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[13] = asuint(emissiveTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[14] = asuint(emissiveTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[15] = asuint(emissiveTC.w);
        g_gpuDecalsAtlasBuffer[decalIdx].words[16] = asuint(temperatureTC.x);
        g_gpuDecalsAtlasBuffer[decalIdx].words[17] = asuint(temperatureTC.y);
        g_gpuDecalsAtlasBuffer[decalIdx].words[18] = asuint(temperatureTC.z);
        g_gpuDecalsAtlasBuffer[decalIdx].words[19] = asuint(temperatureTC.w);
        g_gpuDecalsGeneralBuffer[decalIdx].words[0] = g_spawnCommands[dispatchThreadID.x].general.mask;
        g_gpuDecalsGeneralBuffer[decalIdx].words[1] = g_spawnCommands[dispatchThreadID.x].general.sortOrder;
        g_gpuDecalsGeneralBuffer[decalIdx].words[2] = asuint(g_spawnCommands[dispatchThreadID.x].general.cutoff);
        g_gpuDecalsGeneralBuffer[decalIdx].words[3] = g_spawnCommands[dispatchThreadID.x].general.tintColor;
        g_gpuDecalsGeneralBuffer[decalIdx].words[4] = asuint(g_spawnCommands[dispatchThreadID.x].general.lifetime);
        g_gpuDecalsParallaxBuffer[decalIdx].words[0] = asuint(g_spawnCommands[dispatchThreadID.x].parallax.amplitude);
        g_gpuDecalsParallaxBuffer[decalIdx].words[1] = asuint(g_spawnCommands[dispatchThreadID.x].parallax.offset);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[0] = asuint(g_spawnCommands[dispatchThreadID.x].transform.position.x);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[1] = asuint(position.x);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[2] = asuint(position.y);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[3] = asuint(position.z);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[4] = asuint(g_spawnCommands[dispatchThreadID.x].transform.rotation.x);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[5] = asuint(rotation.x);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[6] = asuint(rotation.y);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[7] = asuint(rotation.z);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[8] = asuint(g_spawnCommands[dispatchThreadID.x].transform.scale.x);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[9] = asuint(scale.x);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[10] = asuint(scale.y);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[11] = asuint(scale.z);
        g_gpuDecalsEmissionBuffer[decalIdx].words[0] = asuint(g_spawnCommands[dispatchThreadID.x].emission.power);
        g_gpuDecalsEmissionBuffer[decalIdx].words[1] = asuint(g_spawnCommands[dispatchThreadID.x].emission.attenuationFactor);
        g_gpuDecalsEmissionBuffer[decalIdx].words[2] = g_spawnCommands[dispatchThreadID.x].emission.gradientIdx;
        g_gpuDecalsAnimationBuffer[decalIdx].words[0] = grid.x;
        g_gpuDecalsAnimationBuffer[decalIdx].words[1] = grid.y;
        g_gpuDecalsAnimationBuffer[decalIdx].words[2] = asuint(g_spawnCommands[dispatchThreadID.x].animation.duration);
        g_gpuDecalsAnimationBuffer[decalIdx].words[3] = g_spawnCommands[dispatchThreadID.x].animation.count;
    }
}

[numthreads(64, 1, 1)]
void fxo_entry10(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    if (g_gpuDecalsReceivers[groupID.x].words[0] != 0u)
    {
        uint words = g_gpuDecalsReceivers[groupID.x].words[2];
        uint words1 = g_gpuDecalsReceivers[groupID.x].words[3];
        uint words2 = g_gpuDecalsReceivers[groupID.x].words[4];
        uint words3 = g_gpuDecalsReceivers[groupID.x].words[5];
        uint words4 = g_gpuDecalsReceivers[groupID.x].words[6];
        uint words5 = g_gpuDecalsReceivers[groupID.x].words[7];
        uint words6 = g_gpuDecalsReceivers[groupID.x].words[8];
        uint words7 = g_gpuDecalsReceivers[groupID.x].words[9];
        uint words8 = g_gpuDecalsReceivers[groupID.x].words[10];
        uint words9 = g_gpuDecalsReceivers[groupID.x].words[11];
        uint words10 = g_gpuDecalsReceivers[groupID.x].words[12];
        uint words11 = g_gpuDecalsReceivers[groupID.x].words[13];

        [loop]
        for (uint index = groupThreadID.x; index < g_gpuDecalsBlockCapacity; index += 64u)
        {
            uint value = groupID.x * g_gpuDecalsBlockCapacity + index;
            uint gpuDecalsGeneralBufferValue = g_gpuDecalsGeneralBuffer[value].words[0];

            if (gpuDecalsGeneralBufferValue != 0u)
            {
                uint gpuDecalsGeneralBufferValue1 = g_gpuDecalsGeneralBuffer[value].words[4];

                g_gpuDecalsGeneralBuffer[value].words[4] = asuint(asfloat(gpuDecalsGeneralBufferValue1) + g_time.w);

                uint words12 = g_gpuDecalsLocalTransformBuffer[value].words[4];
                uint words13 = g_gpuDecalsLocalTransformBuffer[value].words[5];
                uint words14 = g_gpuDecalsLocalTransformBuffer[value].words[6];
                uint words15 = g_gpuDecalsLocalTransformBuffer[value].words[7];
                float product = asfloat(words8) * asfloat(g_gpuDecalsLocalTransformBuffer[value].words[0]);
                float product1 = asfloat(words9) * asfloat(g_gpuDecalsLocalTransformBuffer[value].words[1]);
                float product2 = asfloat(words10) * asfloat(g_gpuDecalsLocalTransformBuffer[value].words[2]);
                float sum = asfloat(words7) * product1 + (-asfloat(words6) * product - -asfloat(words4) * product2);
                float sum1 = asfloat(words7) * product2 + (-asfloat(words4) * product1 - -asfloat(words5) * product);
                float sum2 = asfloat(words7) * product + (-asfloat(words5) * product2 - -asfloat(words6) * product1);

                g_gpuDecalsTransformBuffer[value].words[0] = asuint(asfloat(words)
                    + ((-asfloat(words5) * sum1 - -asfloat(words6) * sum) * 2.0 + product));
                g_gpuDecalsTransformBuffer[value].words[1] = asuint(asfloat(words1)
                    + ((-asfloat(words6) * sum2 - -asfloat(words4) * sum1) * 2.0 + product1));
                g_gpuDecalsTransformBuffer[value].words[2] = asuint(asfloat(words2)
                    + ((-asfloat(words4) * sum - -asfloat(words5) * sum2) * 2.0 + product2));
                g_gpuDecalsTransformBuffer[value].words[3] = asuint(asfloat(words3) + 1.0);
                g_gpuDecalsTransformBuffer[value].words[4] = asuint(asfloat(words4) * asfloat(words15)
                    + (asfloat(words12) * asfloat(words7)
                    + (asfloat(words6) * asfloat(words13) - asfloat(words14) * asfloat(words5))));
                g_gpuDecalsTransformBuffer[value].words[5] = asuint(asfloat(words5) * asfloat(words15)
                    + (asfloat(words13) * asfloat(words7)
                    + (asfloat(words4) * asfloat(words14) - asfloat(words12) * asfloat(words6))));
                g_gpuDecalsTransformBuffer[value].words[6] = asuint(asfloat(words6) * asfloat(words15)
                    + (asfloat(words14) * asfloat(words7)
                    + (asfloat(words5) * asfloat(words12) - asfloat(words13) * asfloat(words4))));
                g_gpuDecalsTransformBuffer[value].words[7] = asuint(asfloat(words15) * asfloat(words7)
                    - dot(float3(asfloat(words12), asfloat(words13), asfloat(words14)),
                    float3(asfloat(words4), asfloat(words5), asfloat(words6))));
                g_gpuDecalsTransformBuffer[value].words[8] = asuint(asfloat(words8)
                    * asfloat(g_gpuDecalsLocalTransformBuffer[value].words[8]));
                g_gpuDecalsTransformBuffer[value].words[9] = asuint(asfloat(words9)
                    * asfloat(g_gpuDecalsLocalTransformBuffer[value].words[9]));
                g_gpuDecalsTransformBuffer[value].words[10] = asuint(asfloat(words10)
                    * asfloat(g_gpuDecalsLocalTransformBuffer[value].words[10]));
                g_gpuDecalsTransformBuffer[value].words[11] = asuint(asfloat(words11)
                    * asfloat(g_gpuDecalsLocalTransformBuffer[value].words[11]));
            }
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry11(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_commandsCount)
    {
        uint decalIdx = g_transformCommands[dispatchThreadID.x].fxo_super.decalIdx;
        float4 position = g_transformCommands[dispatchThreadID.x].transform.position;
        float4 rotation = g_transformCommands[dispatchThreadID.x].transform.rotation;
        float4 scale = g_transformCommands[dispatchThreadID.x].transform.scale;

        g_gpuDecalsLocalTransformBuffer[decalIdx].words[0] = asuint(position.x);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[1] = asuint(position.y);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[2] = asuint(position.z);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[3] = asuint(position.w);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[4] = asuint(rotation.x);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[5] = asuint(rotation.y);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[6] = asuint(rotation.z);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[7] = asuint(rotation.w);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[8] = asuint(scale.x);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[9] = asuint(scale.y);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[10] = asuint(scale.z);
        g_gpuDecalsLocalTransformBuffer[decalIdx].words[11] = asuint(scale.w);
    }
}

technique Animation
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

technique Atlas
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

technique Clear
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

technique Emission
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
        ComputeShader = compile cs_5_0 fxo_entry3();
    }
}

technique Enable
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
        ComputeShader = compile cs_5_0 fxo_entry4();
    }
}

technique General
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

technique Parallax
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
        ComputeShader = compile cs_5_0 fxo_entry6();
    }
}

technique ReceiverTransform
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
        ComputeShader = compile cs_5_0 fxo_entry7();
    }
}

technique Remove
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
        ComputeShader = compile cs_5_0 fxo_entry8();
    }
}

technique Spawn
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
        ComputeShader = compile cs_5_0 fxo_entry9();
    }
}

technique Tick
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
        ComputeShader = compile cs_5_0 fxo_entry10();
    }
}

technique Transform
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
        ComputeShader = compile cs_5_0 fxo_entry11();
    }
}

