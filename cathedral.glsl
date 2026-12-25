// HOLOWATTS — Black Cathedrals, Gold Trim
// Shadertoy / HoloMultiLoader image pass. Procedural gothic skyline,
// three depth layers, gold rim trim + lit pointed-arch windows + rose
// windows. Slow drift. No textures.

float hash(float n) { return fract(sin(n) * 43758.5453123); }

// Silhouette height of one cathedral unit. u in -0.5..0.5 across the unit,
// seed varies tower heights per unit.
float cathedralHeight(float u, float seed) {
    float h = 0.0;
    float v1 = 0.85 + 0.3 * hash(seed);
    float v2 = 0.85 + 0.3 * hash(seed + 7.0);
    // nave roof — wide shallow peak
    h = max(h, 0.34 * max(0.0, 1.0 - abs(u) / 0.46));
    // side towers with spire caps
    float t1 = smoothstep(0.075, 0.065, abs(u + 0.30)) * 0.52 * v1;
    float t2 = smoothstep(0.075, 0.065, abs(u - 0.30)) * 0.52 * v2;
    float s1 = max(0.0, 1.0 - abs(u + 0.30) / 0.075) * 0.20 * v1;
    float s2 = max(0.0, 1.0 - abs(u - 0.30) / 0.075) * 0.20 * v2;
    h = max(h, t1 + s1 * step(0.40, t1));
    h = max(h, t2 + s2 * step(0.40, t2));
    // central spire — tall and thin, the deco exclamation point
    float body = smoothstep(0.085, 0.075, abs(u)) * 0.58;
    float spire = max(0.0, 1.0 - abs(u) / 0.085) * 0.34;
    h = max(h, body + spire * step(0.45, body));
    // flying buttress shoulders
    h = max(h, 0.30 * max(0.0, 1.0 - abs(abs(u) - 0.16) / 0.10));
    return h;
}

// pointed-arch window: p local, returns 0..1 glow shape
float archWindow(vec2 p, vec2 size) {
    vec2 q = abs(p);
    float top = size.y - q.x * 1.6;              // pointed crown
    float d = max(q.x - size.x, p.y - top);
    d = max(d, -p.y - size.y);
    return smoothstep(0.004, -0.004, d);
}

vec3 layer(vec2 uv, float scale, float base, float drift, vec3 body, vec3 trim, float winGlow, float seedOff) {
    vec2 p = vec2(uv.x * scale + drift, uv.y);
    float unit = floor(p.x);
    float u = fract(p.x) - 0.5;
    float h = cathedralHeight(u, unit + seedOff) * scale * 0.38;
    float top = base + h;
    float inside = step(uv.y, top);
    vec3 col = body * inside;

    // gold trim: rim right under the silhouette edge
    float rim = exp(-max(top - uv.y, 0.0) * 90.0) * inside;
    col += trim * rim;

    // lit windows: two rows of pointed arches + rose window on the spire
    if (inside > 0.5 && uv.y > base + 0.02) {
        vec2 wp = vec2(u * scale, uv.y - base + 0.05);
        vec2 cell = vec2(0.13, 0.16);
        vec2 id = floor(wp / cell);
        vec2 lp = mod(wp, cell) - cell * 0.5;
        float lit = step(0.35, hash(id.x * 13.7 + id.y * 7.1 + unit * 3.3 + seedOff));
        float flick = 0.85 + 0.15 * sin(iTime * 2.0 + hash(id.x + id.y * 9.0) * 40.0);
        float w = archWindow(lp, vec2(0.027, 0.052)) * lit * flick;
        // only where the building is tall enough to hold the window
        w *= step(wp.y + 0.06, h);
        col += trim * w * winGlow;

        // rose window: ring + spokes, centered on the central tower
        vec2 rp = vec2(u / scale, uv.y - base - 0.40 * scale * 0.38);
        float rr = length(rp);
        float ra = atan(rp.y, rp.x);
        float ring = smoothstep(0.006, 0.0, abs(rr - 0.0765 / scale))
                   + smoothstep(0.005, 0.0, abs(rr - 0.038 / scale));
        float spokes = smoothstep(0.85, 1.0, 0.5 + 0.5 * sin(ra * 12.0))
                     * step(rr, 0.0765 / scale);
        float rose = clamp(ring + spokes * 0.8, 0.0, 1.0) * step(0.40 * scale * 0.38, h);
        col += trim * rose * winGlow * 1.2;
    }
    return col;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    vec3 gold  = vec3(1.00, 0.76, 0.28);
    vec3 goldD = vec3(0.50, 0.34, 0.09);

    // night sky: black up top, gold haze at the horizon
    vec3 col = mix(vec3(0.10, 0.07, 0.02), vec3(0.0), smoothstep(-0.5, 0.55, uv.y));
    // moon disc with deco ring
    vec2 mp = uv - vec2(0.52, 0.30);
    float mr = length(mp);
    col += gold * smoothstep(0.085, 0.082, mr) * 0.85;
    col += goldD * smoothstep(0.004, 0.0, abs(mr - 0.115)) * 0.8;
    col += goldD * exp(-mr * 4.0) * 0.25;
    // gold fleck stars
    vec2 g = floor(uv * 60.0);
    float hs = hash(g.x * 12.9 + g.y * 78.2);
    col += gold * step(0.985, hs) * (0.4 + 0.6 * sin(iTime * 3.0 + hs * 50.0))
         * smoothstep(0.3, 0.0, length(fract(uv * 60.0) - 0.5)) * smoothstep(-0.1, 0.3, uv.y);

    // three depth layers, back to front
    col = max(col, layer(uv, 1.15, -0.42, iTime * 0.004, vec3(0.045, 0.035, 0.02), goldD * 0.7, 0.35, 31.0));
    col = max(col, layer(uv, 1.65, -0.46, iTime * 0.009 + 3.7, vec3(0.02, 0.016, 0.01), goldD, 0.7, 57.0));
    col = max(col, layer(uv, 2.45, -0.50, iTime * 0.016 + 8.2, vec3(0.0), gold, 1.15, 91.0));

    // ground reflection sheen
    col += goldD * exp(-abs(uv.y + 0.50) * 30.0) * 0.35;

    fragColor = vec4(col, 1.0);
}
