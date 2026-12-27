// HOLOWATTS — Art Deco NYE Countdown
// Numerals are Limelight, a legitimate art-deco display typeface
// (Eben Sorkin, SIL OFL) — real glyph outlines baked in as SDF segments.
// Warm marquee gold, soft halo, film grain: nostalgic, not digitized.
// Shadertoy / HoloMultiLoader image pass. 15s loop:
//   0-10s : 10 -> 1, gold ring drains each second
//   10-15s: 2027 finale with ray burst

vec2 segS(vec2 p, vec2 a, vec2 b, vec2 s) {
    vec2 pa = p - a, ba = b - a;
    float h = clamp(dot(pa, ba) / dot(ba, ba), 0.0, 1.0);
    s.x = min(s.x, length(pa - ba * h));
    // winding: count upward crossings to the right of p
    if ((a.y <= p.y) != (b.y <= p.y)) {
        float xi = a.x + (p.y - a.y) / (b.y - a.y) * (b.x - a.x);
        if (xi > p.x) s.y += (b.y > a.y) ? 1.0 : -1.0;
    }
    return s;
}
vec2 digit0(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.3271,-0.0093), vec2(0.2639,-0.0035), s);
    s = segS(p, vec2(0.2639,-0.0035), vec2(0.2078,0.0137), s);
    s = segS(p, vec2(0.2078,0.0137), vec2(0.1592,0.0424), s);
    s = segS(p, vec2(0.1592,0.0424), vec2(0.1187,0.0825), s);
    s = segS(p, vec2(0.1187,0.0825), vec2(0.0801,0.1472), s);
    s = segS(p, vec2(0.0801,0.1472), vec2(0.0619,0.1991), s);
    s = segS(p, vec2(0.0619,0.1991), vec2(0.0498,0.258), s);
    s = segS(p, vec2(0.0498,0.258), vec2(0.043,0.3594), s);
    s = segS(p, vec2(0.043,0.3594), vec2(0.046,0.4213), s);
    s = segS(p, vec2(0.046,0.4213), vec2(0.062,0.5032), s);
    s = segS(p, vec2(0.062,0.5032), vec2(0.0917,0.5719), s);
    s = segS(p, vec2(0.0917,0.5719), vec2(0.1191,0.6104), s);
    s = segS(p, vec2(0.1191,0.6104), vec2(0.1522,0.6425), s);
    s = segS(p, vec2(0.1522,0.6425), vec2(0.2113,0.6774), s);
    s = segS(p, vec2(0.2113,0.6774), vec2(0.282,0.6961), s);
    s = segS(p, vec2(0.282,0.6961), vec2(0.3354,0.6997), s);
    s = segS(p, vec2(0.3354,0.6997), vec2(0.3869,0.6961), s);
    s = segS(p, vec2(0.3869,0.6961), vec2(0.4548,0.6771), s);
    s = segS(p, vec2(0.4548,0.6771), vec2(0.5117,0.6419), s);
    s = segS(p, vec2(0.5117,0.6419), vec2(0.5435,0.6094), s);
    s = segS(p, vec2(0.5435,0.6094), vec2(0.5693,0.5705), s);
    s = segS(p, vec2(0.5693,0.5705), vec2(0.5973,0.5005), s);
    s = segS(p, vec2(0.5973,0.5005), vec2(0.6124,0.4164), s);
    s = segS(p, vec2(0.6124,0.4164), vec2(0.6152,0.3525), s);
    s = segS(p, vec2(0.6152,0.3525), vec2(0.6121,0.2851), s);
    s = segS(p, vec2(0.6121,0.2851), vec2(0.5959,0.1964), s);
    s = segS(p, vec2(0.5959,0.1964), vec2(0.5659,0.1225), s);
    s = segS(p, vec2(0.5659,0.1225), vec2(0.5381,0.0815), s);
    s = segS(p, vec2(0.5381,0.0815), vec2(0.5056,0.0488), s);
    s = segS(p, vec2(0.5056,0.0488), vec2(0.4478,0.0134), s);
    s = segS(p, vec2(0.4478,0.0134), vec2(0.379,-0.0056), s);
    s = segS(p, vec2(0.379,-0.0056), vec2(0.3271,-0.0093), s);
    s = segS(p, vec2(0.3306,0.0244), vec2(0.3951,0.0315), s);
    s = segS(p, vec2(0.3951,0.0315), vec2(0.4238,0.0404), s);
    s = segS(p, vec2(0.4238,0.0404), vec2(0.4741,0.0688), s);
    s = segS(p, vec2(0.4741,0.0688), vec2(0.5149,0.1115), s);
    s = segS(p, vec2(0.5149,0.1115), vec2(0.5461,0.1684), s);
    s = segS(p, vec2(0.5461,0.1684), vec2(0.5617,0.2148), s);
    s = segS(p, vec2(0.5617,0.2148), vec2(0.5741,0.2855), s);
    s = segS(p, vec2(0.5741,0.2855), vec2(0.5771,0.3511), s);
    s = segS(p, vec2(0.5771,0.3511), vec2(0.5726,0.4313), s);
    s = segS(p, vec2(0.5726,0.4313), vec2(0.5625,0.4858), s);
    s = segS(p, vec2(0.5625,0.4858), vec2(0.5424,0.5425), s);
    s = segS(p, vec2(0.5424,0.5425), vec2(0.5151,0.588), s);
    s = segS(p, vec2(0.5151,0.588), vec2(0.482,0.6217), s);
    s = segS(p, vec2(0.482,0.6217), vec2(0.4342,0.6499), s);
    s = segS(p, vec2(0.4342,0.6499), vec2(0.3774,0.6651), s);
    s = segS(p, vec2(0.3774,0.6651), vec2(0.3345,0.668), s);
    s = segS(p, vec2(0.3345,0.668), vec2(0.3291,0.668), s);
    s = segS(p, vec2(0.3291,0.668), vec2(0.3306,0.0244), s);
    return s;
}
vec2 digit1(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.1367,0.5918), vec2(0.02,0.5518), s);
    s = segS(p, vec2(0.02,0.5518), vec2(0.0046,0.5565), s);
    s = segS(p, vec2(0.0046,0.5565), vec2(0.0004,0.5665), s);
    s = segS(p, vec2(0.0004,0.5665), vec2(0.0038,0.5797), s);
    s = segS(p, vec2(0.0038,0.5797), vec2(0.0169,0.5899), s);
    s = segS(p, vec2(0.0169,0.5899), vec2(0.3862,0.7007), s);
    s = segS(p, vec2(0.3862,0.7007), vec2(0.3862,0.0), s);
    s = segS(p, vec2(0.3862,0.0), vec2(0.1362,0.0), s);
    s = segS(p, vec2(0.1362,0.0), vec2(0.1367,0.5918), s);
    return s;
}
vec2 digit2(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.5425,0.0244), vec2(0.5346,0.0088), s);
    s = segS(p, vec2(0.5346,0.0088), vec2(0.5025,0.0002), s);
    s = segS(p, vec2(0.5025,0.0002), vec2(0.0186,0.0), s);
    s = segS(p, vec2(0.0186,0.0), vec2(0.0374,0.0676), s);
    s = segS(p, vec2(0.0374,0.0676), vec2(0.0983,0.1858), s);
    s = segS(p, vec2(0.0983,0.1858), vec2(0.1709,0.2954), s);
    s = segS(p, vec2(0.1709,0.2954), vec2(0.3406,0.5301), s);
    s = segS(p, vec2(0.3406,0.5301), vec2(0.3595,0.5635), s);
    s = segS(p, vec2(0.3595,0.5635), vec2(0.3669,0.5892), s);
    s = segS(p, vec2(0.3669,0.5892), vec2(0.3618,0.6211), s);
    s = segS(p, vec2(0.3618,0.6211), vec2(0.3408,0.6465), s);
    s = segS(p, vec2(0.3408,0.6465), vec2(0.3059,0.6619), s);
    s = segS(p, vec2(0.3059,0.6619), vec2(0.2489,0.6668), s);
    s = segS(p, vec2(0.2489,0.6668), vec2(0.2034,0.6614), s);
    s = segS(p, vec2(0.2034,0.6614), vec2(0.1599,0.646), s);
    s = segS(p, vec2(0.1599,0.646), vec2(0.1135,0.6183), s);
    s = segS(p, vec2(0.1135,0.6183), vec2(0.0781,0.5798), s);
    s = segS(p, vec2(0.0781,0.5798), vec2(0.0588,0.5749), s);
    s = segS(p, vec2(0.0588,0.5749), vec2(0.0465,0.585), s);
    s = segS(p, vec2(0.0465,0.585), vec2(0.0468,0.6063), s);
    s = segS(p, vec2(0.0468,0.6063), vec2(0.0618,0.6285), s);
    s = segS(p, vec2(0.0618,0.6285), vec2(0.0829,0.6462), s);
    s = segS(p, vec2(0.0829,0.6462), vec2(0.1388,0.6765), s);
    s = segS(p, vec2(0.1388,0.6765), vec2(0.1909,0.6921), s);
    s = segS(p, vec2(0.1909,0.6921), vec2(0.2479,0.6992), s);
    s = segS(p, vec2(0.2479,0.6992), vec2(0.3159,0.6976), s);
    s = segS(p, vec2(0.3159,0.6976), vec2(0.3802,0.6864), s);
    s = segS(p, vec2(0.3802,0.6864), vec2(0.4357,0.6656), s);
    s = segS(p, vec2(0.4357,0.6656), vec2(0.4814,0.636), s);
    s = segS(p, vec2(0.4814,0.636), vec2(0.5137,0.6013), s);
    s = segS(p, vec2(0.5137,0.6013), vec2(0.5281,0.5754), s);
    s = segS(p, vec2(0.5281,0.5754), vec2(0.5388,0.5321), s);
    s = segS(p, vec2(0.5388,0.5321), vec2(0.5376,0.4827), s);
    s = segS(p, vec2(0.5376,0.4827), vec2(0.5271,0.4412), s);
    s = segS(p, vec2(0.5271,0.4412), vec2(0.4811,0.3521), s);
    s = segS(p, vec2(0.4811,0.3521), vec2(0.3334,0.1274), s);
    s = segS(p, vec2(0.3334,0.1274), vec2(0.2866,0.0352), s);
    s = segS(p, vec2(0.2866,0.0352), vec2(0.4405,0.0353), s);
    s = segS(p, vec2(0.4405,0.0353), vec2(0.5224,0.0449), s);
    s = segS(p, vec2(0.5224,0.0449), vec2(0.5357,0.0396), s);
    s = segS(p, vec2(0.5357,0.0396), vec2(0.5425,0.0244), s);
    return s;
}
vec2 digit3(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.2754,0.4023), vec2(0.2979,0.4033), s);
    s = segS(p, vec2(0.2979,0.4033), vec2(0.2979,0.6631), s);
    s = segS(p, vec2(0.2979,0.6631), vec2(0.2383,0.6638), s);
    s = segS(p, vec2(0.2383,0.6638), vec2(0.1782,0.6535), s);
    s = segS(p, vec2(0.1782,0.6535), vec2(0.1418,0.6398), s);
    s = segS(p, vec2(0.1418,0.6398), vec2(0.1063,0.6105), s);
    s = segS(p, vec2(0.1063,0.6105), vec2(0.0928,0.6055), s);
    s = segS(p, vec2(0.0928,0.6055), vec2(0.0757,0.6073), s);
    s = segS(p, vec2(0.0757,0.6073), vec2(0.0659,0.619), s);
    s = segS(p, vec2(0.0659,0.619), vec2(0.0681,0.6343), s);
    s = segS(p, vec2(0.0681,0.6343), vec2(0.085,0.6517), s);
    s = segS(p, vec2(0.085,0.6517), vec2(0.1475,0.6807), s);
    s = segS(p, vec2(0.1475,0.6807), vec2(0.2098,0.6949), s);
    s = segS(p, vec2(0.2098,0.6949), vec2(0.2786,0.6997), s);
    s = segS(p, vec2(0.2786,0.6997), vec2(0.3566,0.6951), s);
    s = segS(p, vec2(0.3566,0.6951), vec2(0.4179,0.6816), s);
    s = segS(p, vec2(0.4179,0.6816), vec2(0.4661,0.6608), s);
    s = segS(p, vec2(0.4661,0.6608), vec2(0.5022,0.6339), s);
    s = segS(p, vec2(0.5022,0.6339), vec2(0.5324,0.5895), s);
    s = segS(p, vec2(0.5324,0.5895), vec2(0.54,0.5636), s);
    s = segS(p, vec2(0.54,0.5636), vec2(0.5417,0.5208), s);
    s = segS(p, vec2(0.5417,0.5208), vec2(0.524,0.4683), s);
    s = segS(p, vec2(0.524,0.4683), vec2(0.4828,0.4232), s);
    s = segS(p, vec2(0.4828,0.4232), vec2(0.447,0.4004), s);
    s = segS(p, vec2(0.447,0.4004), vec2(0.4092,0.3848), s);
    s = segS(p, vec2(0.4092,0.3848), vec2(0.4696,0.3584), s);
    s = segS(p, vec2(0.4696,0.3584), vec2(0.5022,0.3356), s);
    s = segS(p, vec2(0.5022,0.3356), vec2(0.5286,0.3086), s);
    s = segS(p, vec2(0.5286,0.3086), vec2(0.5607,0.2481), s);
    s = segS(p, vec2(0.5607,0.2481), vec2(0.5674,0.2068), s);
    s = segS(p, vec2(0.5674,0.2068), vec2(0.566,0.1678), s);
    s = segS(p, vec2(0.566,0.1678), vec2(0.5515,0.1214), s);
    s = segS(p, vec2(0.5515,0.1214), vec2(0.5229,0.0784), s);
    s = segS(p, vec2(0.5229,0.0784), vec2(0.4893,0.0483), s);
    s = segS(p, vec2(0.4893,0.0483), vec2(0.436,0.019), s);
    s = segS(p, vec2(0.436,0.019), vec2(0.3947,0.0051), s);
    s = segS(p, vec2(0.3947,0.0051), vec2(0.3239,-0.007), s);
    s = segS(p, vec2(0.3239,-0.007), vec2(0.2476,-0.0086), s);
    s = segS(p, vec2(0.2476,-0.0086), vec2(0.2027,-0.0033), s);
    s = segS(p, vec2(0.2027,-0.0033), vec2(0.1402,0.0145), s);
    s = segS(p, vec2(0.1402,0.0145), vec2(0.0835,0.0441), s);
    s = segS(p, vec2(0.0835,0.0441), vec2(0.0449,0.0756), s);
    s = segS(p, vec2(0.0449,0.0756), vec2(0.0254,0.1064), s);
    s = segS(p, vec2(0.0254,0.1064), vec2(0.0266,0.133), s);
    s = segS(p, vec2(0.0266,0.133), vec2(0.0449,0.1385), s);
    s = segS(p, vec2(0.0449,0.1385), vec2(0.0623,0.1275), s);
    s = segS(p, vec2(0.0623,0.1275), vec2(0.0992,0.0797), s);
    s = segS(p, vec2(0.0992,0.0797), vec2(0.1475,0.0494), s);
    s = segS(p, vec2(0.1475,0.0494), vec2(0.216,0.0294), s);
    s = segS(p, vec2(0.216,0.0294), vec2(0.2979,0.0269), s);
    s = segS(p, vec2(0.2979,0.0269), vec2(0.2979,0.3643), s);
    s = segS(p, vec2(0.2979,0.3643), vec2(0.1842,0.364), s);
    s = segS(p, vec2(0.1842,0.364), vec2(0.168,0.3701), s);
    s = segS(p, vec2(0.168,0.3701), vec2(0.1626,0.3823), s);
    s = segS(p, vec2(0.1626,0.3823), vec2(0.1678,0.3973), s);
    s = segS(p, vec2(0.1678,0.3973), vec2(0.1832,0.4048), s);
    s = segS(p, vec2(0.1832,0.4048), vec2(0.2754,0.4023), s);
    s = segS(p, vec2(0.356,0.6514), vec2(0.3335,0.6572), s);
    s = segS(p, vec2(0.3335,0.6572), vec2(0.356,0.6514), s);
    return s;
}
vec2 digit4(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.0771,0.1362), vec2(0.0431,0.1364), s);
    s = segS(p, vec2(0.0431,0.1364), vec2(0.0235,0.1462), s);
    s = segS(p, vec2(0.0235,0.1462), vec2(0.0166,0.1628), s);
    s = segS(p, vec2(0.0166,0.1628), vec2(0.0232,0.1938), s);
    s = segS(p, vec2(0.0232,0.1938), vec2(0.3594,0.6904), s);
    s = segS(p, vec2(0.3594,0.6904), vec2(0.561,0.6904), s);
    s = segS(p, vec2(0.561,0.6904), vec2(0.561,0.1729), s);
    s = segS(p, vec2(0.561,0.1729), vec2(0.6603,0.1795), s);
    s = segS(p, vec2(0.6603,0.1795), vec2(0.6725,0.1732), s);
    s = segS(p, vec2(0.6725,0.1732), vec2(0.6772,0.1602), s);
    s = segS(p, vec2(0.6772,0.1602), vec2(0.6725,0.1473), s);
    s = segS(p, vec2(0.6725,0.1473), vec2(0.6582,0.1402), s);
    s = segS(p, vec2(0.6582,0.1402), vec2(0.561,0.1362), s);
    s = segS(p, vec2(0.561,0.1362), vec2(0.561,0.0), s);
    s = segS(p, vec2(0.561,0.0), vec2(0.311,0.0), s);
    s = segS(p, vec2(0.311,0.0), vec2(0.311,0.1362), s);
    s = segS(p, vec2(0.311,0.1362), vec2(0.0771,0.1362), s);
    s = segS(p, vec2(0.311,0.1729), vec2(0.311,0.5508), s);
    s = segS(p, vec2(0.311,0.5508), vec2(0.0646,0.1782), s);
    s = segS(p, vec2(0.0646,0.1782), vec2(0.0815,0.1729), s);
    s = segS(p, vec2(0.0815,0.1729), vec2(0.311,0.1729), s);
    return s;
}
vec2 digit5(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.1323,0.4497), vec2(0.193,0.4713), s);
    s = segS(p, vec2(0.193,0.4713), vec2(0.2381,0.4804), s);
    s = segS(p, vec2(0.2381,0.4804), vec2(0.2976,0.4832), s);
    s = segS(p, vec2(0.2976,0.4832), vec2(0.3518,0.4783), s);
    s = segS(p, vec2(0.3518,0.4783), vec2(0.3988,0.467), s);
    s = segS(p, vec2(0.3988,0.467), vec2(0.4392,0.4497), s);
    s = segS(p, vec2(0.4392,0.4497), vec2(0.4742,0.4279), s);
    s = segS(p, vec2(0.4742,0.4279), vec2(0.5107,0.3945), s);
    s = segS(p, vec2(0.5107,0.3945), vec2(0.543,0.3481), s);
    s = segS(p, vec2(0.543,0.3481), vec2(0.5574,0.3141), s);
    s = segS(p, vec2(0.5574,0.3141), vec2(0.5681,0.2582), s);
    s = segS(p, vec2(0.5681,0.2582), vec2(0.5681,0.2178), s);
    s = segS(p, vec2(0.5681,0.2178), vec2(0.5494,0.1428), s);
    s = segS(p, vec2(0.5494,0.1428), vec2(0.5308,0.1094), s);
    s = segS(p, vec2(0.5308,0.1094), vec2(0.4912,0.0645), s);
    s = segS(p, vec2(0.4912,0.0645), vec2(0.4376,0.0269), s);
    s = segS(p, vec2(0.4376,0.0269), vec2(0.3747,0.0025), s);
    s = segS(p, vec2(0.3747,0.0025), vec2(0.3025,-0.0085), s);
    s = segS(p, vec2(0.3025,-0.0085), vec2(0.239,-0.007), s);
    s = segS(p, vec2(0.239,-0.007), vec2(0.1654,0.0109), s);
    s = segS(p, vec2(0.1654,0.0109), vec2(0.1112,0.0362), s);
    s = segS(p, vec2(0.1112,0.0362), vec2(0.066,0.0693), s);
    s = segS(p, vec2(0.066,0.0693), vec2(0.0439,0.1079), s);
    s = segS(p, vec2(0.0439,0.1079), vec2(0.0503,0.128), s);
    s = segS(p, vec2(0.0503,0.128), vec2(0.0682,0.131), s);
    s = segS(p, vec2(0.0682,0.131), vec2(0.0829,0.122), s);
    s = segS(p, vec2(0.0829,0.122), vec2(0.1237,0.0737), s);
    s = segS(p, vec2(0.1237,0.0737), vec2(0.1728,0.0451), s);
    s = segS(p, vec2(0.1728,0.0451), vec2(0.2424,0.0271), s);
    s = segS(p, vec2(0.2424,0.0271), vec2(0.3081,0.0259), s);
    s = segS(p, vec2(0.3081,0.0259), vec2(0.3081,0.4463), s);
    s = segS(p, vec2(0.3081,0.4463), vec2(0.2294,0.4441), s);
    s = segS(p, vec2(0.2294,0.4441), vec2(0.1735,0.4292), s);
    s = segS(p, vec2(0.1735,0.4292), vec2(0.1118,0.4029), s);
    s = segS(p, vec2(0.1118,0.4029), vec2(0.0935,0.4087), s);
    s = segS(p, vec2(0.0935,0.4087), vec2(0.0897,0.4205), s);
    s = segS(p, vec2(0.0897,0.4205), vec2(0.1206,0.6899), s);
    s = segS(p, vec2(0.1206,0.6899), vec2(0.1406,0.6953), s);
    s = segS(p, vec2(0.1406,0.6953), vec2(0.2124,0.6904), s);
    s = segS(p, vec2(0.2124,0.6904), vec2(0.3744,0.6913), s);
    s = segS(p, vec2(0.3744,0.6913), vec2(0.4879,0.7007), s);
    s = segS(p, vec2(0.4879,0.7007), vec2(0.5027,0.6951), s);
    s = segS(p, vec2(0.5027,0.6951), vec2(0.5092,0.684), s);
    s = segS(p, vec2(0.5092,0.684), vec2(0.5076,0.6714), s);
    s = segS(p, vec2(0.5076,0.6714), vec2(0.4961,0.6624), s);
    s = segS(p, vec2(0.4961,0.6624), vec2(0.4748,0.6573), s);
    s = segS(p, vec2(0.4748,0.6573), vec2(0.1562,0.6558), s);
    s = segS(p, vec2(0.1562,0.6558), vec2(0.1323,0.4497), s);
    return s;
}
vec2 digit6(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.5356,0.6133), vec2(0.5054,0.6407), s);
    s = segS(p, vec2(0.5054,0.6407), vec2(0.4501,0.6622), s);
    s = segS(p, vec2(0.4501,0.6622), vec2(0.3894,0.6669), s);
    s = segS(p, vec2(0.3894,0.6669), vec2(0.3267,0.6602), s);
    s = segS(p, vec2(0.3267,0.6602), vec2(0.3267,0.0269), s);
    s = segS(p, vec2(0.3267,0.0269), vec2(0.4195,0.0307), s);
    s = segS(p, vec2(0.4195,0.0307), vec2(0.4575,0.0411), s);
    s = segS(p, vec2(0.4575,0.0411), vec2(0.5075,0.0665), s);
    s = segS(p, vec2(0.5075,0.0665), vec2(0.5361,0.0898), s);
    s = segS(p, vec2(0.5361,0.0898), vec2(0.568,0.1289), s);
    s = segS(p, vec2(0.568,0.1289), vec2(0.5886,0.1736), s);
    s = segS(p, vec2(0.5886,0.1736), vec2(0.598,0.2237), s);
    s = segS(p, vec2(0.598,0.2237), vec2(0.5969,0.2724), s);
    s = segS(p, vec2(0.5969,0.2724), vec2(0.5879,0.3134), s);
    s = segS(p, vec2(0.5879,0.3134), vec2(0.5711,0.3483), s);
    s = segS(p, vec2(0.5711,0.3483), vec2(0.5469,0.377), s);
    s = segS(p, vec2(0.5469,0.377), vec2(0.517,0.3979), s);
    s = segS(p, vec2(0.517,0.3979), vec2(0.4689,0.4127), s);
    s = segS(p, vec2(0.4689,0.4127), vec2(0.4234,0.4138), s);
    s = segS(p, vec2(0.4234,0.4138), vec2(0.3792,0.4031), s);
    s = segS(p, vec2(0.3792,0.4031), vec2(0.3613,0.4043), s);
    s = segS(p, vec2(0.3613,0.4043), vec2(0.3547,0.4113), s);
    s = segS(p, vec2(0.3547,0.4113), vec2(0.3533,0.4252), s);
    s = segS(p, vec2(0.3533,0.4252), vec2(0.3702,0.4398), s);
    s = segS(p, vec2(0.3702,0.4398), vec2(0.4395,0.4487), s);
    s = segS(p, vec2(0.4395,0.4487), vec2(0.511,0.4388), s);
    s = segS(p, vec2(0.511,0.4388), vec2(0.563,0.4127), s);
    s = segS(p, vec2(0.563,0.4127), vec2(0.6002,0.374), s);
    s = segS(p, vec2(0.6002,0.374), vec2(0.6276,0.3133), s);
    s = segS(p, vec2(0.6276,0.3133), vec2(0.6367,0.2368), s);
    s = segS(p, vec2(0.6367,0.2368), vec2(0.6291,0.1731), s);
    s = segS(p, vec2(0.6291,0.1731), vec2(0.6063,0.1171), s);
    s = segS(p, vec2(0.6063,0.1171), vec2(0.5827,0.0842), s);
    s = segS(p, vec2(0.5827,0.0842), vec2(0.5362,0.0425), s);
    s = segS(p, vec2(0.5362,0.0425), vec2(0.4838,0.0138), s);
    s = segS(p, vec2(0.4838,0.0138), vec2(0.4454,0.001), s);
    s = segS(p, vec2(0.4454,0.001), vec2(0.3827,-0.0086), s);
    s = segS(p, vec2(0.3827,-0.0086), vec2(0.3354,-0.0085), s);
    s = segS(p, vec2(0.3354,-0.0085), vec2(0.2883,-0.002), s);
    s = segS(p, vec2(0.2883,-0.002), vec2(0.225,0.0197), s);
    s = segS(p, vec2(0.225,0.0197), vec2(0.1705,0.056), s);
    s = segS(p, vec2(0.1705,0.056), vec2(0.1227,0.1104), s);
    s = segS(p, vec2(0.1227,0.1104), vec2(0.0884,0.1808), s);
    s = segS(p, vec2(0.0884,0.1808), vec2(0.0743,0.2356), s);
    s = segS(p, vec2(0.0743,0.2356), vec2(0.0664,0.3296), s);
    s = segS(p, vec2(0.0664,0.3296), vec2(0.0702,0.3955), s);
    s = segS(p, vec2(0.0702,0.3955), vec2(0.0903,0.484), s);
    s = segS(p, vec2(0.0903,0.484), vec2(0.1133,0.536), s);
    s = segS(p, vec2(0.1133,0.536), vec2(0.1439,0.5824), s);
    s = segS(p, vec2(0.1439,0.5824), vec2(0.2002,0.6381), s);
    s = segS(p, vec2(0.2002,0.6381), vec2(0.2646,0.6757), s);
    s = segS(p, vec2(0.2646,0.6757), vec2(0.3379,0.6959), s);
    s = segS(p, vec2(0.3379,0.6959), vec2(0.4241,0.6983), s);
    s = segS(p, vec2(0.4241,0.6983), vec2(0.4697,0.6909), s);
    s = segS(p, vec2(0.4697,0.6909), vec2(0.5114,0.6772), s);
    s = segS(p, vec2(0.5114,0.6772), vec2(0.5605,0.6483), s);
    s = segS(p, vec2(0.5605,0.6483), vec2(0.5812,0.621), s);
    s = segS(p, vec2(0.5812,0.621), vec2(0.5823,0.6042), s);
    s = segS(p, vec2(0.5823,0.6042), vec2(0.5711,0.5949), s);
    s = segS(p, vec2(0.5711,0.5949), vec2(0.5531,0.5965), s);
    s = segS(p, vec2(0.5531,0.5965), vec2(0.5356,0.6133), s);
    return s;
}
vec2 digit7(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.4375,0.0859), vec2(0.4395,0.0), s);
    s = segS(p, vec2(0.4395,0.0), vec2(0.1636,0.0), s);
    s = segS(p, vec2(0.1636,0.0), vec2(0.1644,0.15), s);
    s = segS(p, vec2(0.1644,0.15), vec2(0.1898,0.3395), s);
    s = segS(p, vec2(0.1898,0.3395), vec2(0.2334,0.5181), s);
    s = segS(p, vec2(0.2334,0.5181), vec2(0.2636,0.6032), s);
    s = segS(p, vec2(0.2636,0.6032), vec2(0.2886,0.6558), s);
    s = segS(p, vec2(0.2886,0.6558), vec2(0.0879,0.6553), s);
    s = segS(p, vec2(0.0879,0.6553), vec2(0.0744,0.5713), s);
    s = segS(p, vec2(0.0744,0.5713), vec2(0.0663,0.561), s);
    s = segS(p, vec2(0.0663,0.561), vec2(0.0537,0.5588), s);
    s = segS(p, vec2(0.0537,0.5588), vec2(0.0375,0.5668), s);
    s = segS(p, vec2(0.0375,0.5668), vec2(0.0311,0.5828), s);
    s = segS(p, vec2(0.0311,0.5828), vec2(0.0512,0.6786), s);
    s = segS(p, vec2(0.0512,0.6786), vec2(0.0587,0.6875), s);
    s = segS(p, vec2(0.0587,0.6875), vec2(0.5684,0.6904), s);
    s = segS(p, vec2(0.5684,0.6904), vec2(0.5136,0.5558), s);
    s = segS(p, vec2(0.5136,0.5558), vec2(0.4731,0.4009), s);
    s = segS(p, vec2(0.4731,0.4009), vec2(0.4485,0.2578), s);
    s = segS(p, vec2(0.4485,0.2578), vec2(0.4375,0.0859), s);
    return s;
}
vec2 digit8(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.0708,0.0979), vec2(0.0577,0.1252), s);
    s = segS(p, vec2(0.0577,0.1252), vec2(0.0505,0.16), s);
    s = segS(p, vec2(0.0505,0.16), vec2(0.06,0.2305), s);
    s = segS(p, vec2(0.06,0.2305), vec2(0.0745,0.2601), s);
    s = segS(p, vec2(0.0745,0.2601), vec2(0.097,0.287), s);
    s = segS(p, vec2(0.097,0.287), vec2(0.1234,0.3042), s);
    s = segS(p, vec2(0.1234,0.3042), vec2(0.1492,0.3108), s);
    s = segS(p, vec2(0.1492,0.3108), vec2(0.1638,0.3025), s);
    s = segS(p, vec2(0.1638,0.3025), vec2(0.165,0.2853), s);
    s = segS(p, vec2(0.165,0.2853), vec2(0.1544,0.2736), s);
    s = segS(p, vec2(0.1544,0.2736), vec2(0.1237,0.2617), s);
    s = segS(p, vec2(0.1237,0.2617), vec2(0.1054,0.2424), s);
    s = segS(p, vec2(0.1054,0.2424), vec2(0.0924,0.2109), s);
    s = segS(p, vec2(0.0924,0.2109), vec2(0.0884,0.1736), s);
    s = segS(p, vec2(0.0884,0.1736), vec2(0.0911,0.1474), s);
    s = segS(p, vec2(0.0911,0.1474), vec2(0.102,0.1172), s);
    s = segS(p, vec2(0.102,0.1172), vec2(0.1208,0.0905), s);
    s = segS(p, vec2(0.1208,0.0905), vec2(0.1464,0.068), s);
    s = segS(p, vec2(0.1464,0.068), vec2(0.1791,0.0496), s);
    s = segS(p, vec2(0.1791,0.0496), vec2(0.225,0.0339), s);
    s = segS(p, vec2(0.225,0.0339), vec2(0.2778,0.0255), s);
    s = segS(p, vec2(0.2778,0.0255), vec2(0.3367,0.0248), s);
    s = segS(p, vec2(0.3367,0.0248), vec2(0.3743,0.0318), s);
    s = segS(p, vec2(0.3743,0.0318), vec2(0.4173,0.0504), s);
    s = segS(p, vec2(0.4173,0.0504), vec2(0.4414,0.0698), s);
    s = segS(p, vec2(0.4414,0.0698), vec2(0.4521,0.0977), s);
    s = segS(p, vec2(0.4521,0.0977), vec2(0.4411,0.1341), s);
    s = segS(p, vec2(0.4411,0.1341), vec2(0.4139,0.1648), s);
    s = segS(p, vec2(0.4139,0.1648), vec2(0.3564,0.2082), s);
    s = segS(p, vec2(0.3564,0.2082), vec2(0.1792,0.3215), s);
    s = segS(p, vec2(0.1792,0.3215), vec2(0.127,0.3664), s);
    s = segS(p, vec2(0.127,0.3664), vec2(0.0944,0.4065), s);
    s = segS(p, vec2(0.0944,0.4065), vec2(0.073,0.4537), s);
    s = segS(p, vec2(0.073,0.4537), vec2(0.0659,0.5059), s);
    s = segS(p, vec2(0.0659,0.5059), vec2(0.0794,0.5692), s);
    s = segS(p, vec2(0.0794,0.5692), vec2(0.106,0.6102), s);
    s = segS(p, vec2(0.106,0.6102), vec2(0.147,0.6455), s);
    s = segS(p, vec2(0.147,0.6455), vec2(0.1987,0.6731), s);
    s = segS(p, vec2(0.1987,0.6731), vec2(0.2589,0.691), s);
    s = segS(p, vec2(0.2589,0.691), vec2(0.3277,0.6992), s);
    s = segS(p, vec2(0.3277,0.6992), vec2(0.3844,0.6984), s);
    s = segS(p, vec2(0.3844,0.6984), vec2(0.4445,0.6881), s);
    s = segS(p, vec2(0.4445,0.6881), vec2(0.5,0.6675), s);
    s = segS(p, vec2(0.5,0.6675), vec2(0.5421,0.6398), s);
    s = segS(p, vec2(0.5421,0.6398), vec2(0.5654,0.6115), s);
    s = segS(p, vec2(0.5654,0.6115), vec2(0.5767,0.5857), s);
    s = segS(p, vec2(0.5767,0.5857), vec2(0.5805,0.5479), s);
    s = segS(p, vec2(0.5805,0.5479), vec2(0.5744,0.5065), s);
    s = segS(p, vec2(0.5744,0.5065), vec2(0.5619,0.4778), s);
    s = segS(p, vec2(0.5619,0.4778), vec2(0.5421,0.4549), s);
    s = segS(p, vec2(0.5421,0.4549), vec2(0.5169,0.439), s);
    s = segS(p, vec2(0.5169,0.439), vec2(0.4793,0.4271), s);
    s = segS(p, vec2(0.4793,0.4271), vec2(0.459,0.4343), s);
    s = segS(p, vec2(0.459,0.4343), vec2(0.4586,0.4545), s);
    s = segS(p, vec2(0.4586,0.4545), vec2(0.4697,0.4642), s);
    s = segS(p, vec2(0.4697,0.4642), vec2(0.4995,0.4699), s);
    s = segS(p, vec2(0.4995,0.4699), vec2(0.5192,0.4809), s);
    s = segS(p, vec2(0.5192,0.4809), vec2(0.5358,0.5023), s);
    s = segS(p, vec2(0.5358,0.5023), vec2(0.5442,0.5291), s);
    s = segS(p, vec2(0.5442,0.5291), vec2(0.5374,0.5861), s);
    s = segS(p, vec2(0.5374,0.5861), vec2(0.5043,0.6262), s);
    s = segS(p, vec2(0.5043,0.6262), vec2(0.4714,0.6454), s);
    s = segS(p, vec2(0.4714,0.6454), vec2(0.4268,0.6607), s);
    s = segS(p, vec2(0.4268,0.6607), vec2(0.3796,0.6685), s);
    s = segS(p, vec2(0.3796,0.6685), vec2(0.3277,0.6682), s);
    s = segS(p, vec2(0.3277,0.6682), vec2(0.2922,0.662), s);
    s = segS(p, vec2(0.2922,0.662), vec2(0.2568,0.6453), s);
    s = segS(p, vec2(0.2568,0.6453), vec2(0.2412,0.6266), s);
    s = segS(p, vec2(0.2412,0.6266), vec2(0.2386,0.6043), s);
    s = segS(p, vec2(0.2386,0.6043), vec2(0.2536,0.5624), s);
    s = segS(p, vec2(0.2536,0.5624), vec2(0.2983,0.5147), s);
    s = segS(p, vec2(0.2983,0.5147), vec2(0.3446,0.4807), s);
    s = segS(p, vec2(0.3446,0.4807), vec2(0.5182,0.3736), s);
    s = segS(p, vec2(0.5182,0.3736), vec2(0.5697,0.3316), s);
    s = segS(p, vec2(0.5697,0.3316), vec2(0.5979,0.2996), s);
    s = segS(p, vec2(0.5979,0.2996), vec2(0.6237,0.2432), s);
    s = segS(p, vec2(0.6237,0.2432), vec2(0.6272,0.1901), s);
    s = segS(p, vec2(0.6272,0.1901), vec2(0.6129,0.1321), s);
    s = segS(p, vec2(0.6129,0.1321), vec2(0.5807,0.0831), s);
    s = segS(p, vec2(0.5807,0.0831), vec2(0.5312,0.0429), s);
    s = segS(p, vec2(0.5312,0.0429), vec2(0.4609,0.0111), s);
    s = segS(p, vec2(0.4609,0.0111), vec2(0.3759,-0.006), s);
    s = segS(p, vec2(0.3759,-0.006), vec2(0.2892,-0.0088), s);
    s = segS(p, vec2(0.2892,-0.0088), vec2(0.2095,0.0031), s);
    s = segS(p, vec2(0.2095,0.0031), vec2(0.1574,0.0223), s);
    s = segS(p, vec2(0.1574,0.0223), vec2(0.1067,0.0553), s);
    s = segS(p, vec2(0.1067,0.0553), vec2(0.0708,0.0979), s);
    return s;
}
vec2 digit9(vec2 p) {
    vec2 s = vec2(1e5, 0.0);
    s = segS(p, vec2(0.355,0.6621), vec2(0.26,0.6582), s);
    s = segS(p, vec2(0.26,0.6582), vec2(0.2212,0.6477), s);
    s = segS(p, vec2(0.2212,0.6477), vec2(0.1709,0.6222), s);
    s = segS(p, vec2(0.1709,0.6222), vec2(0.1426,0.5986), s);
    s = segS(p, vec2(0.1426,0.5986), vec2(0.1127,0.5603), s);
    s = segS(p, vec2(0.1127,0.5603), vec2(0.0934,0.5157), s);
    s = segS(p, vec2(0.0934,0.5157), vec2(0.0846,0.4647), s);
    s = segS(p, vec2(0.0846,0.4647), vec2(0.092,0.3861), s);
    s = segS(p, vec2(0.092,0.3861), vec2(0.1086,0.3485), s);
    s = segS(p, vec2(0.1086,0.3485), vec2(0.1343,0.3174), s);
    s = segS(p, vec2(0.1343,0.3174), vec2(0.1648,0.2952), s);
    s = segS(p, vec2(0.1648,0.2952), vec2(0.215,0.2768), s);
    s = segS(p, vec2(0.215,0.2768), vec2(0.2617,0.2714), s);
    s = segS(p, vec2(0.2617,0.2714), vec2(0.3188,0.2751), s);
    s = segS(p, vec2(0.3188,0.2751), vec2(0.3279,0.2637), s);
    s = segS(p, vec2(0.3279,0.2637), vec2(0.3249,0.2478), s);
    s = segS(p, vec2(0.3249,0.2478), vec2(0.3058,0.2388), s);
    s = segS(p, vec2(0.3058,0.2388), vec2(0.2653,0.2369), s);
    s = segS(p, vec2(0.2653,0.2369), vec2(0.2225,0.2402), s);
    s = segS(p, vec2(0.2225,0.2402), vec2(0.1748,0.2521), s);
    s = segS(p, vec2(0.1748,0.2521), vec2(0.1195,0.2808), s);
    s = segS(p, vec2(0.1195,0.2808), vec2(0.0784,0.3244), s);
    s = segS(p, vec2(0.0784,0.3244), vec2(0.0511,0.3918), s);
    s = segS(p, vec2(0.0511,0.3918), vec2(0.0449,0.4541), s);
    s = segS(p, vec2(0.0449,0.4541), vec2(0.0483,0.4975), s);
    s = segS(p, vec2(0.0483,0.4975), vec2(0.0585,0.5373), s);
    s = segS(p, vec2(0.0585,0.5373), vec2(0.0866,0.5905), s);
    s = segS(p, vec2(0.0866,0.5905), vec2(0.1299,0.6357), s);
    s = segS(p, vec2(0.1299,0.6357), vec2(0.1986,0.6767), s);
    s = segS(p, vec2(0.1986,0.6767), vec2(0.2783,0.6971), s);
    s = segS(p, vec2(0.2783,0.6971), vec2(0.3711,0.6965), s);
    s = segS(p, vec2(0.3711,0.6965), vec2(0.4373,0.6796), s);
    s = segS(p, vec2(0.4373,0.6796), vec2(0.4948,0.6481), s);
    s = segS(p, vec2(0.4948,0.6481), vec2(0.5448,0.6005), s);
    s = segS(p, vec2(0.5448,0.6005), vec2(0.5726,0.5584), s);
    s = segS(p, vec2(0.5726,0.5584), vec2(0.5935,0.51), s);
    s = segS(p, vec2(0.5935,0.51), vec2(0.6118,0.4255), s);
    s = segS(p, vec2(0.6118,0.4255), vec2(0.6143,0.3275), s);
    s = segS(p, vec2(0.6143,0.3275), vec2(0.6066,0.264), s);
    s = segS(p, vec2(0.6066,0.264), vec2(0.5808,0.1796), s);
    s = segS(p, vec2(0.5808,0.1796), vec2(0.554,0.1304), s);
    s = segS(p, vec2(0.554,0.1304), vec2(0.5195,0.0869), s);
    s = segS(p, vec2(0.5195,0.0869), vec2(0.4612,0.0379), s);
    s = segS(p, vec2(0.4612,0.0379), vec2(0.4175,0.0148), s);
    s = segS(p, vec2(0.4175,0.0148), vec2(0.3445,-0.0054), s);
    s = segS(p, vec2(0.3445,-0.0054), vec2(0.291,-0.0093), s);
    s = segS(p, vec2(0.291,-0.0093), vec2(0.2266,-0.0036), s);
    s = segS(p, vec2(0.2266,-0.0036), vec2(0.1833,0.0082), s);
    s = segS(p, vec2(0.1833,0.0082), vec2(0.1359,0.0317), s);
    s = segS(p, vec2(0.1359,0.0317), vec2(0.1064,0.0587), s);
    s = segS(p, vec2(0.1064,0.0587), vec2(0.0993,0.0841), s);
    s = segS(p, vec2(0.0993,0.0841), vec2(0.1085,0.0957), s);
    s = segS(p, vec2(0.1085,0.0957), vec2(0.1274,0.0955), s);
    s = segS(p, vec2(0.1274,0.0955), vec2(0.1778,0.05), s);
    s = segS(p, vec2(0.1778,0.05), vec2(0.2369,0.0287), s);
    s = segS(p, vec2(0.2369,0.0287), vec2(0.3002,0.024), s);
    s = segS(p, vec2(0.3002,0.024), vec2(0.355,0.0308), s);
    s = segS(p, vec2(0.355,0.0308), vec2(0.355,0.6621), s);
    return s;
}
float digitSD(int d, vec2 p) {
    vec2 s;
    if (d == 0) s = digit0(p);
    else if (d == 1) s = digit1(p);
    else if (d == 2) s = digit2(p);
    else if (d == 3) s = digit3(p);
    else if (d == 4) s = digit4(p);
    else if (d == 5) s = digit5(p);
    else if (d == 6) s = digit6(p);
    else if (d == 7) s = digit7(p);
    else if (d == 8) s = digit8(p);
    else s = digit9(p);
    return (abs(s.y) > 0.5) ? -s.x : s.x;
}
float advOf(int d) {
    if (d == 0) return 0.6582;
    if (d == 1) return 0.4814;
    if (d == 2) return 0.6094;
    if (d == 3) return 0.6338;
    if (d == 4) return 0.7212;
    if (d == 5) return 0.6147;
    if (d == 6) return 0.6816;
    if (d == 7) return 0.5977;
    if (d == 8) return 0.665;
    return 0.666;
}
// returns vec2(fill, halo); p centered, scale = cap height in uv units
vec2 drawNumber(int n, vec2 p, float scale) {
    int digits[4];
    int count = 1;
    if (n >= 1000) { count = 4; digits[0] = n / 1000; digits[1] = (n / 100) - digits[0] * 10;
                     digits[2] = (n / 10) - (n / 100) * 10; digits[3] = n - (n / 10) * 10; }
    else if (n >= 10) { count = 2; digits[0] = n / 10; digits[1] = n - digits[0] * 10; }
    else digits[0] = n;
    float total = 0.0;
    for (int i = 0; i < 4; i++) if (i < count) total += advOf(digits[i]);
    vec2 q = p / (scale / 0.72) + vec2(total * 0.5, 0.36);
    float d = 1e5;
    float xoff = 0.0;
    for (int i = 0; i < 4; i++) {
        if (i >= count) break;
        d = min(d, digitSD(digits[i], q - vec2(xoff, 0.0)));
        xoff += advOf(digits[i]);
    }
    float aa = 0.010;
    float fill = smoothstep(aa, -aa, d);
    float halo = exp(-max(d, 0.0) * 14.0) * 0.55;
    return vec2(fill, halo);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    float t = mod(iTime, 15.0);
    vec3 gold  = vec3(1.00, 0.78, 0.38);
    vec3 ivory = vec3(1.00, 0.93, 0.78);
    vec3 goldD = vec3(0.50, 0.34, 0.10);
    vec3 col = vec3(0.015, 0.010, 0.006);

    float r = length(uv);
    float ang = atan(uv.y, uv.x);

    // soft warm center glow, like a lit marquee
    col += goldD * exp(-r * 2.6) * 0.35;
    // deco sunburst rays, slow counter-rotation
    float rays = smoothstep(0.35, 1.0, 0.5 + 0.5 * sin(ang * 24.0 + iTime * 0.12));
    col += goldD * rays * 0.13 * smoothstep(0.85, 0.15, r);
    // concentric deco rings
    for (int i = 0; i < 3; i++) {
        float rr = 0.34 + float(i) * 0.045;
        col += gold * smoothstep(0.004, 0.0, abs(r - rr)) * (i == 1 ? 0.75 : 0.38);
    }
    float tick = smoothstep(0.92, 1.0, 0.5 + 0.5 * sin(ang * 60.0));
    col += gold * tick * smoothstep(0.006, 0.0, abs(r - 0.465)) * 0.65;
    // chevron corners
    vec2 a = abs(uv) - vec2(0.78, 0.42);
    col += gold * smoothstep(0.006, 0.0, abs(max(a.x, a.y))) * 0.55;

    vec2 num;
    if (t < 10.0) {
        int n = 10 - int(floor(t));
        float frac = fract(t);
        float breathe = 1.0 + 0.035 * exp(-frac * 5.0);
        float fade = smoothstep(0.0, 0.10, frac) * smoothstep(1.0, 0.86, frac);
        num = drawNumber(n, uv, 0.46 * breathe) * fade;
        float a01 = fract(0.25 - ang / 6.2831853);
        float arc = step(a01, 1.0 - frac);
        col += gold * arc * smoothstep(0.010, 0.004, abs(r - 0.40)) * 1.15;
    } else {
        float ft = t - 10.0;
        float burst = exp(-ft * 1.4);
        float rays2 = pow(0.5 + 0.5 * sin(ang * 36.0 - ft * 2.0), 3.0);
        col += gold * rays2 * burst * smoothstep(0.9, 0.1, r) * 0.8;
        for (int i = 0; i < 3; i++) {
            float rr = ft * 0.35 - float(i) * 0.12;
            col += gold * smoothstep(0.012, 0.0, abs(r - rr)) * exp(-ft * 0.8);
        }
        float rise = smoothstep(0.0, 0.7, ft);
        num = drawNumber(2027, uv - vec2(0.0, (1.0 - rise) * -0.04), 0.36) * rise;
        vec2 g = floor(uv * 40.0);
        float h = fract(sin(dot(g, vec2(127.1, 311.7))) * 43758.5453);
        float tw = step(0.97, h) * (0.5 + 0.5 * sin(iTime * 6.0 + h * 40.0));
        col += gold * tw * smoothstep(0.35, 0.0, length(fract(uv * 40.0) - 0.5)) * rise;
    }
    // numeral: warm vertical gradient, ivory top to deep gold foot
    vec3 face = mix(gold, ivory, clamp(uv.y * 1.6 + 0.55, 0.0, 1.0));
    col += gold * num.y * 0.8;
    col = mix(col, face * 1.25, num.x);

    // film grain + vignette for the nostalgic print feel
    float grain = fract(sin(dot(fragCoord + fract(iTime) * 100.0,
                                vec2(12.9898, 78.233))) * 43758.5453);
    col += (grain - 0.5) * 0.035;
    col *= 1.0 - 0.45 * smoothstep(0.45, 1.05, r);
    fragColor = vec4(col, 1.0);
}
