// HOLOWATTS — Art Deco NYE Countdown
// Shadertoy / HoloMultiLoader image pass. 15s loop:
//   0-10s : 10 -> 1, one digit per second, gold ring drains each second
//   10-15s: 2027 finale with ray burst
// Gold on black. No textures, no audio.

// Art-deco numerals: tall geometric strokes, thick/thin contrast
// (anisotropic distance space), double-line echo. Digit space x 0..0.62, y 0..1.
float sdSeg(vec2 p, vec2 a, vec2 b) {
    vec2 pa = p - a, ba = b - a;
    float h = clamp(dot(pa, ba) / dot(ba, ba), 0.0, 1.0);
    return length(pa - ba * h);
}
float sdArc(vec2 p, vec2 c, vec2 r, float a0, float a1) {
    float d = 1e5;
    vec2 prev = c + r * vec2(cos(a0), sin(a0));
    for (int i = 1; i <= 28; i++) {
        float a = mix(a0, a1, float(i) / 28.0);
        vec2 cur = c + r * vec2(cos(a), sin(a));
        d = min(d, sdSeg(p, prev, cur));
        prev = cur;
    }
    return d;
}
float digitD(int d, vec2 p) {
    vec2 q = p * vec2(0.52, 1.0);
    // S = segment, A = arc, both in compressed space
    if (d == 0) return min(sdArc(q, vec2(0.161, 0.5), vec2(0.161, 0.5), 0.0, 6.28318),
                           sdSeg(q, vec2(0.161, 0.16), vec2(0.161, 0.84)));
    if (d == 1) return min(min(sdSeg(q, vec2(0.031, 0.80), vec2(0.177, 1.0)),
                               sdSeg(q, vec2(0.177, 1.0), vec2(0.177, 0.0))),
                           sdSeg(q, vec2(0.042, 0.0), vec2(0.302, 0.0)));
    if (d == 2) return min(min(sdArc(q, vec2(0.161, 0.76), vec2(0.161, 0.24), 0.0, 3.14159),
                               sdSeg(q, vec2(0.322, 0.76), vec2(0.016, 0.03))),
                           sdSeg(q, vec2(0.0, 0.0), vec2(0.322, 0.0)));
    if (d == 3) return min(sdArc(q, vec2(0.140, 0.75), vec2(0.182, 0.25), -1.5708, 1.5708),
                           sdArc(q, vec2(0.140, 0.26), vec2(0.182, 0.26), -1.5708, 1.5708));
    if (d == 4) return min(min(sdSeg(q, vec2(0.239, 1.0), vec2(0.0, 0.36)),
                               sdSeg(q, vec2(0.0, 0.36), vec2(0.322, 0.36))),
                           sdSeg(q, vec2(0.239, 1.0), vec2(0.239, 0.0)));
    if (d == 5) return min(min(sdSeg(q, vec2(0.312, 1.0), vec2(0.010, 1.0)),
                               sdSeg(q, vec2(0.010, 1.0), vec2(0.010, 0.60))),
                           sdArc(q, vec2(0.156, 0.30), vec2(0.166, 0.30), -1.5708, 2.6704));
    if (d == 6) return min(sdArc(q, vec2(0.161, 0.30), vec2(0.161, 0.30), 0.0, 6.28318),
                           min(sdSeg(q, vec2(0.312, 0.97), vec2(0.083, 0.70)),
                               sdSeg(q, vec2(0.083, 0.70), vec2(0.010, 0.38))));
    if (d == 7) return min(sdSeg(q, vec2(0.0, 1.0), vec2(0.322, 1.0)),
                           sdSeg(q, vec2(0.322, 1.0), vec2(0.104, 0.0)));
    if (d == 8) return min(sdArc(q, vec2(0.161, 0.74), vec2(0.135, 0.26), 0.0, 6.28318),
                           sdArc(q, vec2(0.161, 0.27), vec2(0.161, 0.27), 0.0, 6.28318));
    return min(sdArc(q, vec2(0.161, 0.70), vec2(0.161, 0.30), 0.0, 6.28318),
               min(sdSeg(q, vec2(0.312, 0.62), vec2(0.229, 0.28)),
                   sdSeg(q, vec2(0.229, 0.28), vec2(0.031, 0.03))));
}
float drawNumber(int n, vec2 p, float scale) {
    // p centered, y up; scale = digit height in uv units
    vec2 q = p / scale + vec2(0.0, 0.5);
    float d = 1e5;
    if (n >= 1000) {
        q.x += 1.48;
        d = min(d, digitD(n / 1000, q));
        d = min(d, digitD((n / 100) - (n / 1000) * 10, q - vec2(0.78, 0.0)));
        d = min(d, digitD((n / 10) - (n / 100) * 10, q - vec2(1.56, 0.0)));
        d = min(d, digitD(n - (n / 10) * 10, q - vec2(2.34, 0.0)));
    } else if (n >= 10) {
        q.x += 0.70;
        d = min(d, digitD(n / 10, q));
        d = min(d, digitD(n - (n / 10) * 10, q - vec2(0.78, 0.0)));
    } else {
        q.x += 0.31;
        d = digitD(n, q);
    }
    float aa = 0.012;
    float fill = smoothstep(0.034 + aa, 0.034 - aa, d);
    float echo = smoothstep(0.012, 0.002, abs(d - 0.072)) * 0.55;
    return clamp(fill + echo, 0.0, 1.0);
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
        float d = drawNumber(n, uv, 0.44 * pop);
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
        float d = drawNumber(2027, uv - vec2(0.0, (1.0 - rise) * -0.05), 0.34);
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
