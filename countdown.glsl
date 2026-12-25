// HOLOWATTS — Art Deco NYE Countdown
// Shadertoy / HoloMultiLoader image pass. 15s loop:
//   0-10s : 10 -> 1, one digit per second, gold ring drains each second
//   10-15s: 2027 finale with ray burst
// Gold on black. No textures, no audio.

float digitMask(int d) {
    // 3x5 pixel font, 15 bits, row-major from top-left
    if (d == 0) return 31599.0;
    if (d == 1) return 11415.0;
    if (d == 2) return 29671.0;
    if (d == 3) return 29647.0;
    if (d == 4) return 23497.0;
    if (d == 5) return 31183.0;
    if (d == 6) return 31215.0;
    if (d == 7) return 29330.0;
    if (d == 8) return 31727.0;
    return 31695.0; // 9
}

float digitPixel(int d, vec2 p) {
    // p in digit space: x 0..3, y 0..5 (y up). Rounded cells + glow falloff.
    vec2 cell = floor(p);
    if (cell.x < 0.0 || cell.x > 2.0 || cell.y < 0.0 || cell.y > 4.0) return 0.0;
    int col = int(cell.x);
    int row = 4 - int(cell.y);
    float mask = digitMask(d);
    float bit = mod(floor(mask / exp2(float(14 - (row * 3 + col)))), 2.0);
    if (bit < 0.5) return 0.0;
    vec2 f = fract(p) - 0.5;
    float dist = max(abs(f.x), abs(f.y));
    return smoothstep(0.5, 0.32, dist);
}

float drawNumber(int n, vec2 p, float scale) {
    // p centered, y up. Handles 1, 2 and 4 digit numbers.
    float v = 0.0;
    vec2 q = p / scale;
    if (n >= 1000) {
        float w = 3.6;
        int d0 = n / 1000; int d1 = (n / 100) - d0 * 10;
        int d2 = (n / 10) - (n / 100) * 10; int d3 = n - (n / 10) * 10;
        v += digitPixel(d0, vec2(q.x + w * 1.5 + 1.5, q.y + 2.5));
        v += digitPixel(d1, vec2(q.x + w * 0.5 + 1.5, q.y + 2.5));
        v += digitPixel(d2, vec2(q.x - w * 0.5 + 1.5, q.y + 2.5));
        v += digitPixel(d3, vec2(q.x - w * 1.5 + 1.5, q.y + 2.5));
    } else if (n >= 10) {
        int d0 = n / 10; int d1 = n - d0 * 10;
        v += digitPixel(d0, vec2(q.x + 3.3, q.y + 2.5));
        v += digitPixel(d1, vec2(q.x - 0.3, q.y + 2.5));
    } else {
        v += digitPixel(n, vec2(q.x + 1.5, q.y + 2.5));
    }
    return clamp(v, 0.0, 1.0);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    float t = mod(iTime, 15.0);
    vec3 gold  = vec3(1.00, 0.76, 0.28);
    vec3 goldD = vec3(0.55, 0.38, 0.10);
    vec3 col = vec3(0.0);

    float r = length(uv);
    float ang = atan(uv.y, uv.x);

    // deco sunburst rays, slow counter-rotation
    float rays = smoothstep(0.35, 1.0, 0.5 + 0.5 * sin(ang * 24.0 + iTime * 0.15));
    col += goldD * rays * 0.16 * smoothstep(0.85, 0.15, r);

    // concentric deco rings
    for (int i = 0; i < 3; i++) {
        float rr = 0.34 + float(i) * 0.045;
        col += gold * smoothstep(0.004, 0.0, abs(r - rr)) * (i == 1 ? 0.9 : 0.45);
    }
    // tick marks on outer ring
    float tick = smoothstep(0.92, 1.0, 0.5 + 0.5 * sin(ang * 60.0));
    col += gold * tick * smoothstep(0.006, 0.0, abs(r - 0.465)) * 0.8;

    // chevron corners
    vec2 a = abs(uv) - vec2(0.78, 0.42);
    float chev = smoothstep(0.006, 0.0, abs(max(a.x, a.y)));
    col += gold * chev * 0.7;

    if (t < 10.0) {
        int n = 10 - int(floor(t));
        float frac = fract(t);
        float pop = 1.0 + 0.10 * exp(-frac * 6.0);          // digit punches in
        float fade = smoothstep(1.0, 0.82, frac);             // soft exit
        float d = drawNumber(n, uv, 0.085 * pop);
        col += gold * d * fade * 1.6;
        col += gold * pow(d, 3.0) * 0.8;                     // hot core

        // draining arc = fraction of this second left
        float a01 = fract(0.25 - ang / 6.2831853);
        float arc = step(a01, 1.0 - frac);
        col += gold * arc * smoothstep(0.010, 0.004, abs(r - 0.40)) * 1.4;
    } else {
        float ft = t - 10.0;
        float burst = exp(-ft * 1.4);
        float rays2 = pow(0.5 + 0.5 * sin(ang * 36.0 - ft * 2.0), 3.0);
        col += gold * rays2 * burst * smoothstep(0.9, 0.1, r) * 0.9;
        // expanding shockwave rings
        for (int i = 0; i < 3; i++) {
            float rr = ft * 0.35 - float(i) * 0.12;
            col += gold * smoothstep(0.012, 0.0, abs(r - rr)) * exp(-ft * 0.8);
        }
        float rise = smoothstep(0.0, 0.6, ft);
        float d = drawNumber(2027, uv - vec2(0.0, (1.0 - rise) * -0.05), 0.068);
        col += gold * d * rise * 1.7;
        col += gold * pow(d, 3.0) * 0.9;
        // sparkle flecks
        vec2 g = floor(uv * 40.0);
        float h = fract(sin(dot(g, vec2(127.1, 311.7))) * 43758.5453);
        float tw = step(0.97, h) * (0.5 + 0.5 * sin(iTime * 6.0 + h * 40.0));
        col += gold * tw * smoothstep(0.35, 0.0, length(fract(uv * 40.0) - 0.5)) * rise;
    }

    // vignette
    col *= 1.0 - 0.45 * smoothstep(0.45, 1.05, r);
    fragColor = vec4(col, 1.0);
}
