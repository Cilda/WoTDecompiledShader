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
float4x4 g_gunT;
float4x4 g_prevGunT;
float g_sectorAngleTan;
float g_sectorAngleSin;
float g_sectorAngleCos;
float g_sectorVAngleTan;
float g_sectorDistance;
float g_lineTextureLineSize = 0.0078125;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection bool g_flipFrustum = false : [false, true];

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
Texture2DMS g_depthBuffer;
Texture2D g_lineTexture;

sampler g_lineTextureSampler = sampler_state
{
    Texture = g_lineTexture;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_lineTextureSampler_1 = sampler_state
{
    Texture = g_lineTexture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float sum = input.position0.z + 0.5;
    float product = ((1.0 - sum) * 5.0 / g_sectorDistance + sum) * g_sectorDistance;
    float sum1 = product * 2.0;
    float2 product1 = (sum * 1.9 + 0.1)
        * float2((0.0 < input.position0.xy ? 1 : 0) + (input.position0.xy < 0.0 ? -1 : 0));
    float4 transformed = mul(float4(float3(input.position0.x * (sum1 * g_sectorAngleTan) + product1.x,
        input.position0.y * (sum1 * g_sectorVAngleTan) + product1.y, product), 1.0), g_gunT);

    output.sv_position0 = transformed.w * g_viewProjMat[3] + mul(transformed.xyz, (float3x4)g_viewProjMat);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool FlipFrustum)
{
    PS_OUTPUT output;
    int2 controlValue0;
    float controlValue1;
    float controlValue2;
    float4 controlValue3;
    uint controlValue4;
    precise float2 controlValue5;
    uint controlValue6;
    float controlValue7;
    float controlValue8;
    float controlValue9;
    precise float2 controlValue10;
    uint controlValue11;
    float controlValue12;
    float controlValue13;
    float controlValue14;
    precise float2 controlValue15;
    uint controlValue16;
    precise float4 controlValue17;
    uint controlValue18;
    float controlValue19;
    float controlValue20;
    float controlValue21;
    float controlValue22;
    float controlValue23;
    precise float4 controlValue24;
    uint controlValue25;
    float controlValue26;
    precise float4 controlValue27;
    uint controlValue28;
    float controlValue29;
    precise float4 controlValue30;
    uint controlValue31;
    float controlValue32;
    precise float3 controlValue33;
    uint controlValue34;
    float controlValue35;
    float3 controlValue36;
    precise float3 controlValue37;
    uint controlValue38;
    float controlValue39;
    float controlValue40;
    float controlValue41;
    float3 controlValue42;
    uint controlValue43;
    float controlValue44;
    float controlValue45;
    float3 controlValue46;
    float controlValue47;
    precise float3 controlValue48;
    float controlValue49;
    float3 controlValue50;
    precise float3 controlValue51;
    uint controlValue52;
    float controlValue53;
    float controlValue54;
    float controlValue55;
    float controlValue56;
    float controlValue57;
    float controlValue58;
    float controlValue59;
    float controlValue60;
    precise float controlValue61;
    float controlValue62;
    float3 controlValue63;
    precise float3 controlValue64;
    uint controlValue65;
    float controlValue66;
    float controlValue67;
    float controlValue68;
    float controlValue69;
    float controlValue70;
    float controlValue71;
    uint controlValue72;
    float controlValue73;
    float controlValue74;
    float controlValue75;
    float controlValue76;
    uint controlValue77;
    float controlValue78;
    float controlValue79;
    float controlValue80;
    float controlValue81;
    float controlValue82;
    uint controlValue83;
    float controlValue84;
    float controlValue85;
    float controlValue86;
    float controlValue87;
    precise float controlValue88;
    uint controlValue89;
    float controlValue90;
    float controlValue91;
    float controlValue92;
    float controlValue93;
    uint controlValue94;
    uint controlValue95;
    precise float controlValue96;
    float controlValue97;
    float controlValue98;
    float controlValue99;
    float controlValue100;
    precise float controlValue101;
    uint controlValue102;
    float controlValue103;
    precise float controlValue104;
    float controlValue105;
    float controlValue106;
    float controlValue107;
    float controlValue108;
    float controlValue109;
    float controlValue110;
    precise float controlValue111;
    uint controlValue112;
    precise float controlValue113;
    float controlValue114;
    float controlValue115;
    float controlValue116;
    float controlValue117;
    precise float controlValue118;
    uint controlValue119;
    float controlValue120;
    float controlValue121;
    float controlValue122;
    float controlValue123;
    precise float controlValue124;
    float controlValue125;
    float controlValue126;
    float controlValue127;
    float controlValue128;
    float controlValue129;
    float controlValue130;
    float controlValue131;
    float controlValue132;
    precise float controlValue133;
    uint controlValue134;
    float controlValue135;
    float controlValue136;
    float controlValue137;
    float controlValue138;
    float controlValue139;
    precise float controlValue140;
    uint controlValue141;
    precise float2 controlValue142;
    precise float2 controlValue143;
    float4 controlValue144;
    float4 controlValue145;
    precise float controlValue146;
    float controlValue147;
    precise float2 controlValue148;
    float controlValue149;
    float controlValue150;
    precise float controlValue151;
    precise float controlValue152;
    precise float controlValue153;
    float controlValue154;
    precise float2 controlValue155;
    precise float2 controlValue156;
    float4 controlValue157;
    precise float3 controlValue158;
    precise float3 controlValue159;
    float controlValue160;
    float controlValue161;
    float controlValue162;
    float controlValue163;
    float controlValue164;
    float controlValue165;
    float controlValue166;
    float controlValue167;
    precise float controlValue168;
    float controlValue169;
    float controlValue170;
    float controlValue171;
    float controlValue172;
    float controlValue173;
    float controlValue174;
    float controlValue175;
    float controlValue176;
    precise float controlValue177;
    uint controlValue178;
    float controlValue179;
    float controlValue180;
    float controlValue181;
    float controlValue182;
    precise float controlValue183;
    uint controlValue184;
    precise float controlValue185;
    precise float controlValue186;
    precise float controlValue187;
    precise float controlValue188;
    float controlValue189;
    precise float2 controlValue190;
    uint controlValue191;
    float controlValue192;
    float controlValue193;
    float controlValue194;
    float controlValue195;
    precise float controlValue196;
    precise float controlValue197;
    precise float controlValue198;
    precise float controlValue199;
    float controlValue200;
    precise float controlValue201;
    precise float controlValue202;
    precise float controlValue203;
    float controlValue204;
    float controlValue205;
    float controlValue206;
    float controlValue207;
    precise float controlValue208;
    precise float controlValue209;
    uint controlValue210;
    float controlValue211;
    float controlValue212;
    float controlValue213;
    float controlValue214;
    precise float controlValue215;
    uint controlValue216;
    float controlValue217;
    float controlValue218;
    float controlValue219;
    float controlValue220;
    precise float controlValue221;
    uint controlValue222;
    float controlValue223;
    precise float controlValue224;
    float controlValue225;
    float controlValue226;
    float controlValue227;
    float controlValue228;
    precise float controlValue229;
    precise float controlValue230;
    uint controlValue231;
    float controlValue232;
    float controlValue233;
    float controlValue234;
    float controlValue235;
    float controlValue236;
    precise float controlValue237;
    uint controlValue238;
    float controlValue239;
    float controlValue240;
    float controlValue241;
    float controlValue242;
    precise float controlValue243;
    precise float2 controlValue244;
    uint controlValue245;
    float dxbcRegister0_0_0;
    uint dxbcRegister0_0_1;
    float dxbcRegister0_0_2;
    float dxbcRegister0_0_3;
    float dxbcRegister0_1_0;
    uint dxbcRegister0_1_1;
    float dxbcRegister0_1_2;
    float dxbcRegister0_1_3;
    float dxbcRegister0_2_0;
    float dxbcRegister0_2_1;
    float dxbcRegister0_2_2;
    float dxbcRegister0_3_0;
    float dxbcRegister0_3_1;
    float dxbcRegister0_3_2;
    float dxbcRegister0_3_3;
    float dxbcRegister0_4_0;
    float dxbcRegister0_4_1;
    float dxbcRegister0_4_2;
    float dxbcRegister0_4_3;
    float dxbcMoveSnapshot0;
    float dxbcRegister0_2_3;
    float dxbcRegister2_0_0;
    float dxbcRegister2_0_1;
    float dxbcRegister2_0_2;
    float dxbcMoveSnapshot1;
    float dxbcRegister2_0_3;

    controlValue0 = int2(input.sv_position0.xy);
    controlValue1 = asfloat(controlValue0.x);
    controlValue2 = asfloat(controlValue0.y);
    controlValue3 = g_depthBuffer.Load(int2(asint(float2(controlValue1, controlValue2)).xy), int(0));

    if (FlipFrustum == false) {
        controlValue4 = uint((controlValue3.x >= input.sv_position0.z ? 0xffffffffu : 0u));
    }

    if (FlipFrustum == true) {
        controlValue245 = uint((controlValue3.x < input.sv_position0.z ? 0xffffffffu : 0u));
    }

    dxbcRegister0_0_0 = controlValue3.x;

    if (FlipFrustum == false) {
        dxbcRegister0_0_1 = controlValue4.x;
    }

    if (FlipFrustum == true) {
        dxbcRegister0_0_1 = controlValue245.x;
    }

    dxbcRegister0_0_2 = controlValue3.z;
    dxbcRegister0_0_3 = controlValue3.w;

    if ((dxbcRegister0_0_1 != 0)) {
        discard;
    }

    controlValue5 = (input.sv_position0.xy * float2(g_screen.z, g_screen.w));
    controlValue6 = asuint(controlValue5.x);
    dxbcRegister0_0_1 = controlValue6.x;
    dxbcRegister0_0_2 = controlValue5.y;
    controlValue7 = asfloat(dxbcRegister0_0_1);
    controlValue8 = asfloat(dxbcRegister0_0_1);
    controlValue9 = asfloat(dxbcRegister0_0_1);
    controlValue10 = (float2(controlValue8, dxbcRegister0_0_2) / float2(g_DRRParams.x, g_DRRParams.y));
    controlValue11 = asuint(controlValue10.x);
    dxbcRegister0_0_1 = controlValue11.x;
    dxbcRegister0_0_2 = controlValue10.y;
    controlValue12 = asfloat(dxbcRegister0_0_1);
    controlValue13 = asfloat(dxbcRegister0_0_1);
    controlValue14 = asfloat(dxbcRegister0_0_1);
    controlValue15 = mad(float2(controlValue13, dxbcRegister0_0_2), float2(2.0f, -2.0f), float2(-1.0f, 1.0f));
    controlValue16 = asuint(controlValue15.x);
    dxbcRegister0_0_1 = controlValue16.x;
    dxbcRegister0_0_2 = controlValue15.y;
    controlValue17 = (float4(dxbcRegister0_0_2, dxbcRegister0_0_2, dxbcRegister0_0_2, dxbcRegister0_0_2) * 
        float4(g_invViewProjMat[1][0], g_invViewProjMat[1][1], g_invViewProjMat[1][2], g_invViewProjMat[1][3]));
    dxbcRegister0_1_0 = controlValue17.x;
    controlValue18 = asuint(controlValue17.y);
    dxbcRegister0_1_1 = controlValue18.x;
    dxbcRegister0_1_2 = controlValue17.z;
    dxbcRegister0_1_3 = controlValue17.w;
    controlValue19 = asfloat(dxbcRegister0_0_1);
    controlValue20 = asfloat(dxbcRegister0_0_1);
    controlValue21 = asfloat(dxbcRegister0_0_1);
    controlValue22 = asfloat(dxbcRegister0_0_1);
    controlValue23 = asfloat(dxbcRegister0_1_1);
    controlValue24 = mad(float4(controlValue19, controlValue20, controlValue21, controlValue22),
        float4(g_invViewProjMat[0][0], g_invViewProjMat[0][1], g_invViewProjMat[0][2], g_invViewProjMat[0][3]),
        float4(dxbcRegister0_1_0, controlValue23, dxbcRegister0_1_2, dxbcRegister0_1_3));
    dxbcRegister0_1_0 = controlValue24.x;
    controlValue25 = asuint(controlValue24.y);
    dxbcRegister0_1_1 = controlValue25.x;
    dxbcRegister0_1_2 = controlValue24.z;
    dxbcRegister0_1_3 = controlValue24.w;
    controlValue26 = asfloat(dxbcRegister0_1_1);
    controlValue27 = mad(float4(dxbcRegister0_0_0, dxbcRegister0_0_0, dxbcRegister0_0_0, dxbcRegister0_0_0),
        float4(g_invViewProjMat[2][0], g_invViewProjMat[2][1], g_invViewProjMat[2][2], g_invViewProjMat[2][3]),
        float4(dxbcRegister0_1_0, controlValue26, dxbcRegister0_1_2, dxbcRegister0_1_3));
    dxbcRegister0_0_0 = controlValue27.x;
    controlValue28 = asuint(controlValue27.y);
    dxbcRegister0_0_1 = controlValue28.x;
    dxbcRegister0_0_2 = controlValue27.z;
    dxbcRegister0_0_3 = controlValue27.w;
    controlValue29 = asfloat(dxbcRegister0_0_1);
    controlValue30 = (float4(dxbcRegister0_0_0, controlValue29, dxbcRegister0_0_2, dxbcRegister0_0_3) + 
        float4(g_invViewProjMat[3][0], g_invViewProjMat[3][1], g_invViewProjMat[3][2], g_invViewProjMat[3][3]));
    dxbcRegister0_0_0 = controlValue30.x;
    controlValue31 = asuint(controlValue30.y);
    dxbcRegister0_0_1 = controlValue31.x;
    dxbcRegister0_0_2 = controlValue30.z;
    dxbcRegister0_0_3 = controlValue30.w;
    controlValue32 = asfloat(dxbcRegister0_0_1);
    controlValue33 = (float3(dxbcRegister0_0_0, controlValue32, dxbcRegister0_0_2) / float3(dxbcRegister0_0_3,
        dxbcRegister0_0_3, dxbcRegister0_0_3));
    dxbcRegister0_0_0 = controlValue33.x;
    controlValue34 = asuint(controlValue33.y);
    dxbcRegister0_0_1 = controlValue34.x;
    dxbcRegister0_0_2 = controlValue33.z;
    controlValue35 = asfloat(dxbcRegister0_0_1);
    controlValue36 = (-float3(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z));
    controlValue37 = (float3(dxbcRegister0_0_0, controlValue35, dxbcRegister0_0_2) + controlValue36);
    dxbcRegister0_1_0 = controlValue37.x;
    controlValue38 = asuint(controlValue37.y);
    dxbcRegister0_1_1 = controlValue38.x;
    dxbcRegister0_1_2 = controlValue37.z;
    controlValue39 = asfloat(dxbcRegister0_1_1);
    controlValue40 = dot(float3(dxbcRegister0_1_0, controlValue39, dxbcRegister0_1_2), float3(g_cameraDir.x,
        g_cameraDir.y, g_cameraDir.z));
    dxbcRegister0_0_3 = controlValue40.x;
    controlValue41 = asfloat(dxbcRegister0_0_1);
    controlValue42 = ddx(float3(dxbcRegister0_0_2, dxbcRegister0_0_0, controlValue41));
    dxbcRegister0_1_0 = controlValue42.x;
    controlValue43 = asuint(controlValue42.y);
    dxbcRegister0_1_1 = controlValue43.x;
    dxbcRegister0_1_2 = controlValue42.z;
    controlValue44 = asfloat(dxbcRegister0_0_1);
    controlValue45 = asfloat(dxbcRegister0_0_1);
    controlValue46 = ddy(float3(controlValue44, dxbcRegister0_0_2, dxbcRegister0_0_0));
    dxbcRegister0_2_0 = controlValue46.x;
    dxbcRegister0_2_1 = controlValue46.y;
    dxbcRegister0_2_2 = controlValue46.z;
    controlValue47 = asfloat(dxbcRegister0_1_1);
    controlValue48 = (float3(dxbcRegister0_1_0, controlValue47, dxbcRegister0_1_2) * float3(dxbcRegister0_2_0,
        dxbcRegister0_2_1, dxbcRegister0_2_2));
    dxbcRegister0_3_0 = controlValue48.x;
    dxbcRegister0_3_1 = controlValue48.y;
    dxbcRegister0_3_2 = controlValue48.z;
    controlValue49 = asfloat(dxbcRegister0_1_1);
    controlValue50 = (-float3(dxbcRegister0_3_0, dxbcRegister0_3_1, dxbcRegister0_3_2));
    controlValue51 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_0, controlValue49), float3(dxbcRegister0_2_1,
        dxbcRegister0_2_2, dxbcRegister0_2_0), controlValue50);
    dxbcRegister0_1_0 = controlValue51.x;
    controlValue52 = asuint(controlValue51.y);
    dxbcRegister0_1_1 = controlValue52.x;
    dxbcRegister0_1_2 = controlValue51.z;
    controlValue53 = asfloat(dxbcRegister0_1_1);
    controlValue54 = asfloat(dxbcRegister0_1_1);
    controlValue55 = dot(float3(dxbcRegister0_1_0, controlValue53, dxbcRegister0_1_2), float3(dxbcRegister0_1_0,
        controlValue54, dxbcRegister0_1_2));
    dxbcRegister0_1_0 = controlValue55.x;
    controlValue56 = rsqrt(dxbcRegister0_1_0);
    dxbcRegister0_1_0 = controlValue56.x;
    controlValue57 = asfloat(dxbcRegister0_1_1);
    controlValue58 = asfloat(dxbcRegister0_1_1);
    controlValue59 = asfloat(dxbcRegister0_1_1);
    controlValue60 = asfloat(dxbcRegister0_1_1);
    controlValue61 = saturate((dxbcRegister0_1_0 * controlValue57));
    dxbcRegister0_1_0 = controlValue61.x;
    controlValue62 = asfloat(dxbcRegister0_0_1);
    controlValue63 = (-float3(g_gunT[3][0], g_gunT[3][1], g_gunT[3][2]));
    controlValue64 = (float3(dxbcRegister0_0_0, controlValue62, dxbcRegister0_0_2) + controlValue63);
    controlValue65 = asuint(controlValue64.x);
    dxbcRegister0_1_1 = controlValue65.x;
    dxbcRegister0_1_2 = controlValue64.y;
    dxbcRegister0_1_3 = controlValue64.z;
    controlValue66 = asfloat(dxbcRegister0_1_1);
    controlValue67 = asfloat(dxbcRegister0_1_1);
    controlValue68 = dot(float3(g_gunT[0][0], g_gunT[0][1], g_gunT[0][2]), float3(controlValue66,
        dxbcRegister0_1_2, dxbcRegister0_1_3));
    dxbcRegister0_2_0 = controlValue68.x;
    controlValue69 = asfloat(dxbcRegister0_1_1);
    controlValue70 = asfloat(dxbcRegister0_1_1);
    controlValue71 = dot(float3(g_gunT[1][0], g_gunT[1][1], g_gunT[1][2]), float3(controlValue69,
        dxbcRegister0_1_2, dxbcRegister0_1_3));
    controlValue72 = asuint(controlValue71.x);
    dxbcRegister0_0_1 = controlValue72.x;
    controlValue73 = asfloat(dxbcRegister0_1_1);
    controlValue74 = asfloat(dxbcRegister0_1_1);
    controlValue75 = dot(float3(g_gunT[2][0], g_gunT[2][1], g_gunT[2][2]), float3(controlValue73,
        dxbcRegister0_1_2, dxbcRegister0_1_3));
    dxbcRegister0_2_1 = controlValue75.x;
    controlValue76 = dot(float2(dxbcRegister0_2_0, dxbcRegister0_2_1), float2(dxbcRegister0_2_0,
        dxbcRegister0_2_1));
    controlValue77 = asuint(controlValue76.x);
    dxbcRegister0_1_1 = controlValue77.x;
    controlValue78 = asfloat(dxbcRegister0_1_1);
    controlValue79 = asfloat(dxbcRegister0_1_1);
    controlValue80 = asfloat(dxbcRegister0_1_1);
    controlValue81 = asfloat(dxbcRegister0_1_1);
    controlValue82 = rsqrt(controlValue79);
    controlValue83 = asuint(controlValue82.x);
    dxbcRegister0_1_1 = controlValue83.x;
    controlValue84 = asfloat(dxbcRegister0_1_1);
    controlValue85 = asfloat(dxbcRegister0_1_1);
    controlValue86 = asfloat(dxbcRegister0_1_1);
    controlValue87 = asfloat(dxbcRegister0_1_1);
    controlValue88 = (controlValue85 * dxbcRegister0_2_1);
    controlValue89 = asuint(controlValue88.x);
    dxbcRegister0_1_1 = controlValue89.x;
    controlValue90 = asfloat(dxbcRegister0_1_1);
    controlValue91 = asfloat(dxbcRegister0_1_1);
    controlValue92 = asfloat(dxbcRegister0_1_1);
    controlValue93 = asfloat(dxbcRegister0_1_1);
    controlValue94 = uint((controlValue91.x >= g_sectorAngleCos ? 0xffffffffu : 0u));
    dxbcRegister0_1_1 = controlValue94.x;
    controlValue95 = (dxbcRegister0_1_1 & uint(1065353216u));
    dxbcRegister0_1_1 = controlValue95.x;
    controlValue96 = (g_sectorVAngleTan + float(-0.02f));
    dxbcRegister0_1_2 = controlValue96.x;
    controlValue97 = asfloat(dxbcRegister0_0_1);
    controlValue98 = asfloat(dxbcRegister0_0_1);
    controlValue99 = asfloat(dxbcRegister0_0_1);
    controlValue100 = asfloat(dxbcRegister0_0_1);
    controlValue101 = (controlValue98 / dxbcRegister0_2_1);
    controlValue102 = asuint(controlValue101.x);
    dxbcRegister0_0_1 = controlValue102.x;
    controlValue103 = (-dxbcRegister0_1_2);
    controlValue104 = (controlValue103 + g_sectorVAngleTan);
    dxbcRegister0_1_3 = controlValue104.x;
    controlValue105 = (-dxbcRegister0_1_2);
    controlValue106 = asfloat(dxbcRegister0_0_1);
    controlValue107 = asfloat(dxbcRegister0_0_1);
    controlValue108 = asfloat(dxbcRegister0_0_1);
    controlValue109 = asfloat(dxbcRegister0_0_1);
    controlValue110 = abs(controlValue106);
    controlValue111 = (controlValue105 + controlValue110);
    controlValue112 = asuint(controlValue111.x);
    dxbcRegister0_0_1 = controlValue112.x;
    controlValue113 = (float(1.0f) / dxbcRegister0_1_3);
    dxbcRegister0_1_2 = controlValue113.x;
    controlValue114 = asfloat(dxbcRegister0_0_1);
    controlValue115 = asfloat(dxbcRegister0_0_1);
    controlValue116 = asfloat(dxbcRegister0_0_1);
    controlValue117 = asfloat(dxbcRegister0_0_1);
    controlValue118 = saturate((controlValue115 * dxbcRegister0_1_2));
    controlValue119 = asuint(controlValue118.x);
    dxbcRegister0_0_1 = controlValue119.x;
    controlValue120 = asfloat(dxbcRegister0_0_1);
    controlValue121 = asfloat(dxbcRegister0_0_1);
    controlValue122 = asfloat(dxbcRegister0_0_1);
    controlValue123 = asfloat(dxbcRegister0_0_1);
    controlValue124 = mad(controlValue122, float(-2.0f), float(3.0f));
    dxbcRegister0_1_2 = controlValue124.x;
    controlValue125 = asfloat(dxbcRegister0_0_1);
    controlValue126 = asfloat(dxbcRegister0_0_1);
    controlValue127 = asfloat(dxbcRegister0_0_1);
    controlValue128 = asfloat(dxbcRegister0_0_1);
    controlValue129 = asfloat(dxbcRegister0_0_1);
    controlValue130 = asfloat(dxbcRegister0_0_1);
    controlValue131 = asfloat(dxbcRegister0_0_1);
    controlValue132 = asfloat(dxbcRegister0_0_1);
    controlValue133 = (controlValue126 * controlValue130);
    controlValue134 = asuint(controlValue133.x);
    dxbcRegister0_0_1 = controlValue134.x;
    controlValue135 = (-dxbcRegister0_1_2);
    controlValue136 = asfloat(dxbcRegister0_0_1);
    controlValue137 = asfloat(dxbcRegister0_0_1);
    controlValue138 = asfloat(dxbcRegister0_0_1);
    controlValue139 = asfloat(dxbcRegister0_0_1);
    controlValue140 = mad(controlValue135, controlValue137, float(1.0f));
    controlValue141 = asuint(controlValue140.x);
    dxbcRegister0_0_1 = controlValue141.x;
    controlValue142 = (float2(dxbcRegister0_0_2, dxbcRegister0_0_0) * float2(g_lineTextureLineSize,
        g_lineTextureLineSize));
    dxbcRegister0_0_0 = controlValue142.x;
    dxbcRegister0_0_2 = controlValue142.y;
    controlValue143 = (float2(dxbcRegister0_0_0, dxbcRegister0_0_2) * float2(33.333336f, 33.333336f));
    dxbcRegister0_0_0 = controlValue143.x;
    dxbcRegister0_0_2 = controlValue143.y;
    controlValue144 = tex2D(g_lineTextureSampler, float2(dxbcRegister0_0_2, dxbcRegister0_0_0));
    dxbcRegister0_3_0 = controlValue144.x;
    dxbcRegister0_3_1 = controlValue144.y;
    dxbcRegister0_3_2 = controlValue144.z;
    dxbcRegister0_3_3 = controlValue144.w;
    controlValue145 = tex2D(g_lineTextureSampler, float2(dxbcRegister0_0_0, dxbcRegister0_0_2));
    dxbcRegister0_4_0 = controlValue145.x;
    dxbcRegister0_4_1 = controlValue145.y;
    dxbcRegister0_4_2 = controlValue145.z;
    dxbcRegister0_4_3 = controlValue145.w;
    controlValue146 = saturate((dxbcRegister0_3_3 + dxbcRegister0_4_3));
    dxbcRegister0_0_0 = controlValue146.x;
    controlValue147 = (-dxbcRegister0_2_0);
    dxbcMoveSnapshot0 = controlValue147.x;
    dxbcRegister0_2_2 = dxbcMoveSnapshot0;
    controlValue148 = (float2(g_sectorAngleCos, g_sectorAngleSin) * float2(1.0f, -1.0f));
    dxbcRegister0_1_2 = controlValue148.x;
    dxbcRegister0_1_3 = controlValue148.y;
    controlValue149 = dot(float2(dxbcRegister0_1_2, dxbcRegister0_1_3), float2(dxbcRegister0_2_1,
        dxbcRegister0_2_2));
    dxbcRegister0_3_0 = controlValue149.x;
    controlValue150 = dot(float2(g_sectorAngleSin, g_sectorAngleCos), float2(dxbcRegister0_2_1,
        dxbcRegister0_2_2));
    dxbcRegister0_3_1 = controlValue150.x;
    controlValue151 = (g_screen.x * g_projMat[0][0]);
    dxbcRegister0_0_2 = controlValue151.x;
    controlValue152 = (dxbcRegister0_0_2 * float(0.4f));
    dxbcRegister0_0_2 = controlValue152.x;
    controlValue153 = (dxbcRegister0_0_2 / dxbcRegister0_0_3);
    dxbcRegister0_0_2 = controlValue153.x;
    controlValue154 = min(dxbcRegister0_0_2, float(33.333336f));
    dxbcRegister0_0_2 = controlValue154.x;
    controlValue155 = (float2(dxbcRegister0_0_2, dxbcRegister0_0_2) * float2(dxbcRegister0_3_0,
        dxbcRegister0_3_1));
    dxbcRegister0_0_2 = controlValue155.x;
    dxbcRegister0_0_3 = controlValue155.y;
    controlValue156 = mad(float2(dxbcRegister0_0_2, dxbcRegister0_0_3), float2(g_lineTextureLineSize,
        g_lineTextureLineSize), float2(0.0f, 0.5f));
    dxbcRegister0_0_2 = controlValue156.x;
    dxbcRegister0_0_3 = controlValue156.y;
    controlValue157 = tex2D(g_lineTextureSampler_1, float2(dxbcRegister0_0_2, dxbcRegister0_0_3));
    dxbcRegister0_3_0 = controlValue157.x;
    dxbcRegister0_3_1 = controlValue157.y;
    dxbcRegister0_3_2 = controlValue157.z;
    dxbcRegister0_3_3 = controlValue157.w;
    controlValue158 = (float3(dxbcRegister0_2_1, dxbcRegister0_2_1, dxbcRegister0_2_1) + float3(-7.0f, -6.0f,
        -200.0f));
    dxbcRegister0_2_0 = controlValue158.x;
    dxbcRegister0_2_2 = controlValue158.y;
    dxbcRegister0_2_3 = controlValue158.z;
    controlValue159 = saturate((float3(dxbcRegister0_2_0, dxbcRegister0_2_2, dxbcRegister0_2_3) * float3(0.2f,
        0.33333334f, -0.005263158f)));
    dxbcRegister0_2_0 = controlValue159.x;
    dxbcRegister0_2_2 = controlValue159.y;
    dxbcRegister0_2_3 = controlValue159.z;
    controlValue160 = asfloat(dxbcRegister0_0_1);
    controlValue161 = asfloat(dxbcRegister0_0_1);
    controlValue162 = asfloat(dxbcRegister0_0_1);
    controlValue163 = asfloat(dxbcRegister0_0_1);
    controlValue164 = asfloat(dxbcRegister0_0_1);
    controlValue165 = asfloat(dxbcRegister0_0_1);
    controlValue166 = asfloat(dxbcRegister0_0_1);
    controlValue167 = asfloat(dxbcRegister0_0_1);
    controlValue168 = (controlValue162 * controlValue166);
    dxbcRegister0_0_2 = controlValue168.x;
    controlValue169 = asfloat(dxbcRegister0_1_1);
    controlValue170 = asfloat(dxbcRegister0_1_1);
    controlValue171 = asfloat(dxbcRegister0_1_1);
    controlValue172 = asfloat(dxbcRegister0_1_1);
    controlValue173 = asfloat(dxbcRegister0_0_1);
    controlValue174 = asfloat(dxbcRegister0_0_1);
    controlValue175 = asfloat(dxbcRegister0_0_1);
    controlValue176 = asfloat(dxbcRegister0_0_1);
    controlValue177 = (controlValue170 * controlValue174);
    controlValue178 = asuint(controlValue177.x);
    dxbcRegister0_0_1 = controlValue178.x;
    controlValue179 = asfloat(dxbcRegister0_0_1);
    controlValue180 = asfloat(dxbcRegister0_0_1);
    controlValue181 = asfloat(dxbcRegister0_0_1);
    controlValue182 = asfloat(dxbcRegister0_0_1);
    controlValue183 = (dxbcRegister0_1_0 * controlValue180);
    controlValue184 = asuint(controlValue183.x);
    dxbcRegister0_0_1 = controlValue184.x;
    controlValue185 = mad(dxbcRegister0_2_3, float(-2.0f), float(3.0f));
    dxbcRegister0_0_3 = controlValue185.x;
    controlValue186 = (dxbcRegister0_2_3 * dxbcRegister0_2_3);
    dxbcRegister0_1_2 = controlValue186.x;
    controlValue187 = (dxbcRegister0_0_3 * dxbcRegister0_1_2);
    dxbcRegister0_0_3 = controlValue187.x;
    controlValue188 = (dxbcRegister0_0_0 * dxbcRegister0_0_3);
    dxbcRegister0_0_0 = controlValue188.x;
    controlValue189 = asfloat(dxbcRegister0_0_1);
    controlValue190 = (float2(dxbcRegister0_2_0, dxbcRegister0_2_2) * float2(dxbcRegister0_0_0,
        controlValue189));
    dxbcRegister0_0_0 = controlValue190.x;
    controlValue191 = asuint(controlValue190.y);
    dxbcRegister0_0_1 = controlValue191.x;
    controlValue192 = asfloat(dxbcRegister0_1_1);
    controlValue193 = asfloat(dxbcRegister0_1_1);
    controlValue194 = asfloat(dxbcRegister0_1_1);
    controlValue195 = asfloat(dxbcRegister0_1_1);
    controlValue196 = (controlValue192 * dxbcRegister0_0_0);
    dxbcRegister0_0_0 = controlValue196.x;
    controlValue197 = (dxbcRegister0_0_2 * dxbcRegister0_0_0);
    dxbcRegister0_0_0 = controlValue197.x;
    controlValue198 = (dxbcRegister0_0_0 * float(0.5f));
    dxbcRegister0_0_0 = controlValue198.x;
    controlValue199 = mad(dxbcRegister0_1_0, float(20.0f), float(-19.0f));
    dxbcRegister0_0_3 = controlValue199.x;
    controlValue200 = max(dxbcRegister0_0_3, float(0.0f));
    dxbcRegister0_0_3 = controlValue200.x;
    controlValue201 = (dxbcRegister0_0_3 * dxbcRegister0_0_3);
    dxbcRegister0_0_3 = controlValue201.x;
    controlValue202 = (dxbcRegister0_0_3 * dxbcRegister0_0_0);
    dxbcRegister0_0_0 = controlValue202.x;
    controlValue203 = (dxbcRegister0_0_0 * float(4.0f));
    dxbcRegister0_0_0 = controlValue203.x;
    controlValue204 = asfloat(dxbcRegister0_0_1);
    controlValue205 = asfloat(dxbcRegister0_0_1);
    controlValue206 = asfloat(dxbcRegister0_0_1);
    controlValue207 = asfloat(dxbcRegister0_0_1);
    controlValue208 = saturate(mad(controlValue204, float(0.1f), dxbcRegister0_0_0));
    dxbcRegister0_0_0 = controlValue208.x;
    controlValue209 = (dxbcRegister0_2_0 * dxbcRegister0_3_3);
    controlValue210 = asuint(controlValue209.x);
    dxbcRegister0_0_1 = controlValue210.x;
    controlValue211 = asfloat(dxbcRegister0_0_1);
    controlValue212 = asfloat(dxbcRegister0_0_1);
    controlValue213 = asfloat(dxbcRegister0_0_1);
    controlValue214 = asfloat(dxbcRegister0_0_1);
    controlValue215 = (dxbcRegister0_1_0 * controlValue212);
    controlValue216 = asuint(controlValue215.x);
    dxbcRegister0_0_1 = controlValue216.x;
    controlValue217 = asfloat(dxbcRegister0_0_1);
    controlValue218 = asfloat(dxbcRegister0_0_1);
    controlValue219 = asfloat(dxbcRegister0_0_1);
    controlValue220 = asfloat(dxbcRegister0_0_1);
    controlValue221 = (dxbcRegister0_0_2 * controlValue218);
    controlValue222 = asuint(controlValue221.x);
    dxbcRegister0_0_1 = controlValue222.x;
    controlValue223 = (-dxbcRegister0_0_0);
    controlValue224 = (controlValue223 + float(1.0f));
    dxbcRegister0_0_2 = controlValue224.x;
    controlValue225 = asfloat(dxbcRegister0_0_1);
    controlValue226 = asfloat(dxbcRegister0_0_1);
    controlValue227 = asfloat(dxbcRegister0_0_1);
    controlValue228 = asfloat(dxbcRegister0_0_1);
    controlValue229 = mad(controlValue225, dxbcRegister0_0_2, dxbcRegister0_0_0);
    dxbcRegister0_0_0 = controlValue229.x;
    controlValue230 = saturate((dxbcRegister0_2_1 / g_sectorDistance));
    controlValue231 = asuint(controlValue230.x);
    dxbcRegister0_0_1 = controlValue231.x;
    controlValue232 = asfloat(dxbcRegister0_0_1);
    controlValue233 = asfloat(dxbcRegister0_0_1);
    controlValue234 = asfloat(dxbcRegister0_0_1);
    controlValue235 = asfloat(dxbcRegister0_0_1);
    controlValue236 = (-controlValue232);
    controlValue237 = (controlValue236 + float(1.0f));
    controlValue238 = asuint(controlValue237.x);
    dxbcRegister0_0_1 = controlValue238.x;
    controlValue239 = asfloat(dxbcRegister0_0_1);
    controlValue240 = asfloat(dxbcRegister0_0_1);
    controlValue241 = asfloat(dxbcRegister0_0_1);
    controlValue242 = asfloat(dxbcRegister0_0_1);
    controlValue243 = (controlValue239 * dxbcRegister0_0_0);
    dxbcRegister0_0_0 = controlValue243.x;
    controlValue244 = (float2(dxbcRegister0_0_0, dxbcRegister0_0_0) * float2(0.125f, 1.25f));
    dxbcRegister2_0_0 = controlValue244.x;
    dxbcRegister2_0_1 = controlValue244.y;
    dxbcRegister2_0_2 = controlValue244.x;
    dxbcMoveSnapshot1 = dxbcRegister0_0_0;
    dxbcRegister2_0_3 = dxbcMoveSnapshot1;
    output.sv_target0 = float4(dxbcRegister2_0_0, dxbcRegister2_0_1, dxbcRegister2_0_2, dxbcRegister2_0_3);

    return output;
}

technique SECTOR
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (g_flipFrustum) ? CW : CCW;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_flipFrustum);
    }
}

