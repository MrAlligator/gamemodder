// ============================================================================
// NFS Undercover Visual Fix (Custom ReShade Shader)
// Designed for Need for Speed: Undercover (PC / DirectX 9)
//
// Features:
//   1. Neutralizes the heavy yellow-orange vanilla tint ("piss filter")
//   2. Softly tames overblown sky/highlight bloom
//   3. Balanced contrast, saturation, and subtle sharpening
//   4. Built-in Before/After Split-Screen preview
//   5. Bilingual UI: English (default) & Bahasa Indonesia
//
// Language Switch (in ReShade Preprocessor Definitions):
//   NFSUC_LANG_ID=0  -> English (Default)
//   NFSUC_LANG_ID=1  -> Bahasa Indonesia
// ============================================================================

#include "ReShade.fxh"

#ifndef NFSUC_LANG_ID
    #define NFSUC_LANG_ID 0
#endif

#if NFSUC_LANG_ID == 1
    #define CAT_COLOR        "Warna & Tint"
    #define CAT_LIGHT        "Pencahayaan & Kontras"
    #define CAT_SHARP        "Ketajaman"
    #define CAT_PREVIEW      "Pratinjau Before / After"

    #define LBL_DEYELLOW     "Kekuatan De-Yellow"
    #define TIP_DEYELLOW     "Menetralkan filter warna kuning-oranye pekat bawaan NFS Undercover."
    #define LBL_TEMP         "Suhu Warna (Temperature)"
    #define TIP_TEMP         "Negatif = lebih sejuk/biru, Positif = lebih hangat."
    #define LBL_BLOOM        "Redam Highlight / Bloom"
    #define TIP_BLOOM        "Menekan area terang/silau agar langit dan pantulan lebih nyaman dilihat."
    #define LBL_CONTRAST     "Peningkatan Kontras"
    #define TIP_CONTRAST     "Menambah kedalaman kontras agar gambar tidak terlihat pudar."
    #define LBL_SAT          "Saturasi Warna"
    #define TIP_SAT          "1.00 = normal, >1.00 = warna lebih hidup, <1.00 = lebih kalem."
    #define LBL_SHARP        "Ketajaman (Crispness)"
    #define TIP_SHARP        "Menajamkan tekstur jalan dan bodi mobil tanpa noise berlebih."
    #define LBL_SPLIT        "Aktifkan Split-Screen Before/After"
    #define TIP_SPLIT        "Kiri = Original (Before), Kanan = Mod Aktif (After)."
    #define LBL_SPLITPOS     "Posisi Garis Split"
    #define LBL_TECH         "NFS Undercover Visual Fix (ID)"
    #define TIP_TECH         "Mengurangi filter kuning-oranye, bloom berlebih, dan menambah ketajaman di NFS Undercover. Ubah NFSUC_LANG_ID=0 di Preprocessor Definitions untuk Bahasa Inggris."
#else
    #define CAT_COLOR        "Color & Tint"
    #define CAT_LIGHT        "Lighting & Contrast"
    #define CAT_SHARP        "Sharpness"
    #define CAT_PREVIEW      "Before / After Preview"

    #define LBL_DEYELLOW     "De-Yellow Strength"
    #define TIP_DEYELLOW     "Neutralizes the heavy yellow-orange vanilla tint in NFS Undercover."
    #define LBL_TEMP         "Color Temperature"
    #define TIP_TEMP         "Negative = cooler/bluer, Positive = warmer."
    #define LBL_BLOOM        "Highlight / Bloom Tame"
    #define TIP_BLOOM        "Gently compresses blown-out highlights and sky bloom."
    #define LBL_CONTRAST     "Contrast Boost"
    #define TIP_CONTRAST     "Adds S-curve depth so the image looks less washed out."
    #define LBL_SAT          "Saturation"
    #define TIP_SAT          "1.00 = neutral, >1.00 = more vivid, <1.00 = softer colors."
    #define LBL_SHARP        "Crispness / Sharpen"
    #define TIP_SHARP        "Enhances road and car body detail without harsh halos."
    #define LBL_SPLIT        "Enable Before/After Split-Screen"
    #define TIP_SPLIT        "Left = Original (Before), Right = Mod Active (After)."
    #define LBL_SPLITPOS     "Split Position"
    #define LBL_TECH         "NFS Undercover Visual Fix"
    #define TIP_TECH         "Reduces yellow-orange tint, tames bloom, and improves clarity in NFS Undercover. Set NFSUC_LANG_ID=1 in Preprocessor Definitions for Bahasa Indonesia."
#endif

uniform float fDeYellow <
    ui_category = CAT_COLOR;
    ui_type = "slider";
    ui_min = 0.0; ui_max = 1.0; ui_step = 0.05;
    ui_label = LBL_DEYELLOW;
    ui_tooltip = TIP_DEYELLOW;
> = 0.55;

uniform float fTemperature <
    ui_category = CAT_COLOR;
    ui_type = "slider";
    ui_min = -0.3; ui_max = 0.3; ui_step = 0.01;
    ui_label = LBL_TEMP;
    ui_tooltip = TIP_TEMP;
> = -0.06;

uniform float fSaturation <
    ui_category = CAT_COLOR;
    ui_type = "slider";
    ui_min = 0.5; ui_max = 1.5; ui_step = 0.02;
    ui_label = LBL_SAT;
    ui_tooltip = TIP_SAT;
> = 1.06;

uniform float fBloomTame <
    ui_category = CAT_LIGHT;
    ui_type = "slider";
    ui_min = 0.0; ui_max = 1.0; ui_step = 0.05;
    ui_label = LBL_BLOOM;
    ui_tooltip = TIP_BLOOM;
> = 0.35;

uniform float fContrast <
    ui_category = CAT_LIGHT;
    ui_type = "slider";
    ui_min = 0.0; ui_max = 0.5; ui_step = 0.02;
    ui_label = LBL_CONTRAST;
    ui_tooltip = TIP_CONTRAST;
> = 0.14;

uniform float fSharpen <
    ui_category = CAT_SHARP;
    ui_type = "slider";
    ui_min = 0.0; ui_max = 1.5; ui_step = 0.05;
    ui_label = LBL_SHARP;
    ui_tooltip = TIP_SHARP;
> = 0.45;

uniform bool bSplitScreen <
    ui_category = CAT_PREVIEW;
    ui_label = LBL_SPLIT;
    ui_tooltip = TIP_SPLIT;
> = false;

uniform float fSplitPos <
    ui_category = CAT_PREVIEW;
    ui_type = "slider";
    ui_min = 0.05; ui_max = 0.95; ui_step = 0.01;
    ui_label = LBL_SPLITPOS;
> = 0.50;

float3 ApplySharpen(float2 texcoord, float3 center)
{
    if (fSharpen <= 0.001)
        return center;

    float2 px = ReShade::PixelSize;
    float3 n = tex2D(ReShade::BackBuffer, texcoord + float2(0.0, -px.y)).rgb;
    float3 s = tex2D(ReShade::BackBuffer, texcoord + float2(0.0,  px.y)).rgb;
    float3 e = tex2D(ReShade::BackBuffer, texcoord + float2( px.x, 0.0)).rgb;
    float3 w = tex2D(ReShade::BackBuffer, texcoord + float2(-px.x, 0.0)).rgb;

    float3 blur = (n + s + e + w) * 0.25;
    float3 diff = clamp(center - blur, -0.06, 0.06);
    return saturate(center + diff * fSharpen);
}

float4 PS_NFSUC_VisualFix(float4 vpos : SV_Position, float2 texcoord : TexCoord) : SV_Target
{
    float3 orig = tex2D(ReShade::BackBuffer, texcoord).rgb;

    if (bSplitScreen)
    {
        if (abs(texcoord.x - fSplitPos) < ReShade::PixelSize.x * 1.5)
            return float4(1.0, 1.0, 1.0, 1.0);
        if (texcoord.x < fSplitPos)
            return float4(orig, 1.0);
    }

    // 1. Subtle Sharpening
    float3 col = ApplySharpen(texcoord, orig);

    // 2. Neutralize Yellow/Orange Tint
    float3 neutralTint = float3(
        col.r * (1.0 - 0.14 * fDeYellow),
        col.g * (1.0 - 0.06 * fDeYellow),
        col.b * (1.0 + 0.16 * fDeYellow)
    );
    col = saturate(neutralTint);

    // 3. Color Temperature
    col.r = saturate(col.r + fTemperature * 0.25);
    col.b = saturate(col.b - fTemperature * 0.25);

    // 4. Highlight / Bloom Taming
    float luma = dot(col, float3(0.2126, 0.7152, 0.0722));
    float highlightMask = smoothstep(0.62, 1.0, luma);
    float3 tamed = col / (1.0 + col * (0.45 * fBloomTame));
    col = saturate(lerp(col, tamed * 1.12, highlightMask * fBloomTame));

    // 5. Gentle S-Curve Contrast
    float3 sCurve = col * col * (3.0 - 2.0 * col);
    col = lerp(col, sCurve, fContrast);

    // 6. Saturation Balance
    float lumaFinal = dot(col, float3(0.2126, 0.7152, 0.0722));
    col = saturate(lerp(float3(lumaFinal, lumaFinal, lumaFinal), col, fSaturation));

    return float4(col, 1.0);
}

technique NFSUC_VisualFix <
    ui_label = LBL_TECH;
    ui_tooltip = TIP_TECH;
>
{
    pass
    {
        VertexShader = PostProcessVS;
        PixelShader = PS_NFSUC_VisualFix;
    }
}
