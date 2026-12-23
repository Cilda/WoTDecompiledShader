// Decompiled by fxopack.

// --- loose global constants ($Globals) ---
float4 g_uvTransform;
float g_mip;
float g_element;
float4 g_colorMultiplier;
float4 g_backgroundUVScale;
float4 g_backgroundColor;
bool g_backgroundFill;
bool g_disableAlpha;
bool g_grayscaleMode;
bool g_isArray;

// --- selection variables ($Selection) ---
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];

Texture2D g_backgroundMap;
Texture2D g_diffuseMap;
Texture2DArray g_diffuseMapArray;

SamplerState SS_TEXTURE_VIEWER_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_backgroundMapSmplSampler = sampler_state
{
    Texture = g_backgroundMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float2 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    uint4 r0 = 0u;

    v0.xy = input.position0;
    v1.xy = input.texcoord0;
    v2.xyzw = input.color0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    precise float4 fxo_shader_fxo_precise_71 = float4(g_uvTransform.x, g_uvTransform.y, g_uvTransform.z, g_uvTransform.w).xyxx + float4(0.5f, 0.5f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_71)).xy;
    precise float4 fxo_shader_fxo_precise_260 = v1.xxxy + float4(0.0f, 0.0f, -0.5f, -0.5f);
    r0.zw = asuint((fxo_shader_fxo_precise_260)).zw;
    precise float4 fxo_shader_fxo_precise_381 = mad(asfloat(r0.zwzz), float4(g_uvTransform.x, g_uvTransform.y, g_uvTransform.z, g_uvTransform.w).zwzz, asfloat(r0.xyxx));
    o1.xy = (fxo_shader_fxo_precise_381).xy;
    precise float4 fxo_shader_fxo_precise_576 = v1.xxxy * float4(g_backgroundUVScale.x, g_backgroundUVScale.y, g_backgroundUVScale.z, g_backgroundUVScale.w).xxxy;
    o1.zw = (fxo_shader_fxo_precise_576).zw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o1.zw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;
    v1.zw = input.texcoord1;

    if (asuint((float4(asfloat((g_backgroundFill) ? 0xffffffffu : 0u), asfloat((g_disableAlpha) ? 0xffffffffu : 0u), asfloat((g_grayscaleMode) ? 0xffffffffu : 0u), asfloat((g_isArray) ? 0xffffffffu : 0u)).xxxx).x) == 0u) {
        r0.xyzw = asuint((tex2D(g_backgroundMapSmplSampler, v1.zwzz.xy).xyzw)).xyzw;
    }
    else {
        r0.xyzw = asuint((float4(g_backgroundColor.x, g_backgroundColor.y, g_backgroundColor.z, g_backgroundColor.w).xyzw)).xyzw;
    }
    if (asuint((float4(asfloat((g_backgroundFill) ? 0xffffffffu : 0u), asfloat((g_disableAlpha) ? 0xffffffffu : 0u), asfloat((g_grayscaleMode) ? 0xffffffffu : 0u), asfloat((g_isArray) ? 0xffffffffu : 0u)).wwww).x) != 0u) {
        r1.xy = asuint((v1.xyxx)).xy;
        r1.z = asuint((float4(g_mip, g_element, 0.0f, 0.0f).yyyy)).z;
        r1.xyzw = asuint((g_diffuseMapArray.SampleLevel(SS_TEXTURE_VIEWER_shared, asfloat(r1.xyzx).xyz, float4(g_mip, g_element, 0.0f, 0.0f).xxxx.x).xyzw)).xyzw;
    }
    else {
        r1.xyzw = asuint((g_diffuseMap.SampleLevel(SS_TEXTURE_VIEWER_shared, v1.xyxx.xy, float4(g_mip, g_element, 0.0f, 0.0f).xxxx.x).xyzw)).xyzw;
    }
    r2.xy = asuint((asfloat((v1.xyxx < float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
    r2.zw = asuint((asfloat((float4(0.0f, 0.0f, 1.0f, 1.0f) < v1.xxxy) ? 0xffffffffu : 0u))).zw;
    r2.x = asuint((asfloat(asuint(asfloat(r2.zzzz)) | asuint(asfloat(r2.xxxx))))).x;
    r2.x = asuint((asfloat(asuint(asfloat(r2.yyyy)) | asuint(asfloat(r2.xxxx))))).x;
    r2.x = asuint((asfloat(asuint(asfloat(r2.wwww)) | asuint(asfloat(r2.xxxx))))).x;
    r3.x = asuint((dot(asfloat(r1.xyzw).xyzw, float4(g_colorMultiplier.x, g_colorMultiplier.y, g_colorMultiplier.z, g_colorMultiplier.w).xyzw.xyzw).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_1723 = asfloat(r1.xyzw) * float4(g_colorMultiplier.x, g_colorMultiplier.y, g_colorMultiplier.z, g_colorMultiplier.w).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_1723)).xyzw;
    r1.w = asuint((asuint(float4(asfloat((g_backgroundFill) ? 0xffffffffu : 0u), asfloat((g_disableAlpha) ? 0xffffffffu : 0u), asfloat((g_grayscaleMode) ? 0xffffffffu : 0u), asfloat((g_isArray) ? 0xffffffffu : 0u)).yyyy) != 0u ? (1.0f).xxxx : asfloat(r1.wwww))).w;
    r3.y = asuint(((1.0f).xxxx)).y;
    r1.xyzw = asuint((saturate(asuint(float4(asfloat((g_backgroundFill) ? 0xffffffffu : 0u), asfloat((g_disableAlpha) ? 0xffffffffu : 0u), asfloat((g_grayscaleMode) ? 0xffffffffu : 0u), asfloat((g_isArray) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xyzw)))).xyzw;
    precise float4 fxo_shader_fxo_precise_2511 = (-asfloat(r0.xyzw)) + asfloat(r1.xyzw);
    r3.xyzw = asuint((fxo_shader_fxo_precise_2511)).xyzw;
    precise float4 fxo_shader_fxo_precise_2638 = mad(asfloat(r1.wwww), asfloat(r3.xyzw), asfloat(r0.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_2638)).xyzw;
    o0.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

technique TextureViewer
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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

