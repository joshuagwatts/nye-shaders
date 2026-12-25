// HOLOWATTS — West Front (really cathedral-like end of the spectrum)
// Raymarched gothic facade: twin towers + spires + pinnacles, rose
// window with spokes, three pointed portals, gallery arcade, buttresses,
// gable. Black stone, gold art-deco inlay, deco sunburst plaza.
// Camera slow orbit. No textures.

float sdBox(vec3 p, vec3 c, vec3 b) {
    vec3 q = abs(p - c) - b;
    return length(max(q, 0.0)) + min(max(q.x, max(q.y, q.z)), 0.0);
}
float sdCone(vec3 p, vec3 c, float h, float r) {
    vec2 q = vec2(length(p.xz - c.xz), p.y - c.y);
    vec2 a = vec2(r, 0.0), b = vec2(0.0, h), ba = b - a;
    float t = clamp(dot(q - a, ba) / dot(ba, ba), 0.0, 1.0);
    float d = length(q - (a + ba * t));
    bool inside = q.y > 0.0 && q.y < h && q.x < r * (1.0 - q.y / h);
    return inside ? -d : d;
}
float archPrism(vec3 p, float cx, float w, float h) {
    float top = h - abs(p.x - cx) * 1.15;
    float d2 = max(abs(p.x - cx) - w, p.y - top);
    d2 = max(d2, -3.0 - p.y);
    return max(d2, abs(p.z - 0.2) - 0.85);
}

vec2 map(vec3 p) {
    float d = sdBox(p, vec3(0.0, 0.5, -0.2), vec3(3.4, 3.5, 0.55));
    for (int s = -1; s <= 1; s += 2) {
        float sx = float(s);
        d = min(d, sdBox(p, vec3(sx * 2.65, 1.4, 0.0), vec3(0.98, 4.4, 0.98)));
        d = min(d, sdCone(p, vec3(sx * 2.65, 5.8, 0.0), 2.7, 1.05));
        for (int i = 0; i < 2; i++) {
            float px = (i == 0) ? 1.75 : 3.55;
            d = min(d, sdCone(p, vec3(sx * px, 5.5, 0.9), 1.15, 0.30));
            d = min(d, sdCone(p, vec3(sx * px, 5.5, -0.9), 1.15, 0.30));
        }
        d = min(d, sdBox(p, vec3(sx * 1.55, -1.4, 0.75), vec3(0.30, 1.7, 0.42)));
        d = min(d, sdCone(p, vec3(sx * 1.55, 0.3, 0.75), 0.85, 0.34));
        d = max(d, -archPrism(p, sx * 2.65, 0.34, 4.9));   // tower lancets
    }
    // gable
    float gable = max(abs(p.x) - 1.7 + (p.y - 4.0) * 0.85, abs(p.z + 0.2) - 0.55);
    gable = max(gable, max(4.0 - p.y, p.y - 6.0));
    d = min(d, gable);
    // rose window: ring, spokes, hub
    float rr = length(vec2(p.x, p.y - 2.55));
    float ang = atan(p.y - 2.55, p.x);
    d = min(d, length(vec2(rr - 1.08, abs(p.z - 0.42))) - 0.10);
    float spoke = max(abs(sin(ang * 6.0)) * rr - 0.045, abs(p.z - 0.42) - 0.09);
    spoke = max(spoke, max(rr - 1.08, 0.22 - rr));
    d = min(d, spoke);
    d = min(d, length(vec2(rr - 0.24, abs(p.z - 0.42))) - 0.07);
    // portals
    d = max(d, -archPrism(p, 0.0, 0.82, 0.1));
    d = max(d, -archPrism(p, 1.95, 0.55, -0.5));
    d = max(d, -archPrism(p, -1.95, 0.55, -0.5));
    // gallery arcade niches
    float ax = mod(p.x + 0.34, 0.68) - 0.34;
    float niche = max(abs(ax) - 0.20, (p.y - 1.05) - (0.42 - abs(ax) * 1.1));
    niche = max(niche, max(0.55 - p.y, abs(p.z - 0.45) - 0.28));
    if (abs(p.x) < 3.3) d = max(d, -niche);
    d = min(d, p.y + 3.0);
    return vec2(d, abs(p.x));
}

vec3 calcNormal(vec3 p) {
    float e = 0.002;
    vec2 k = vec2(1.0, -1.0);
    return normalize(k.xyy * map(p + k.xyy * e).x +
                     k.yyx * map(p + k.yyx * e).x +
                     k.yxy * map(p + k.yxy * e).x +
                     k.xxx * map(p + k.xxx * e).x);
}

float deco(vec3 p, vec3 n) {
    float out_ = 0.0;
    float face = step(0.75, n.z);
    float rr = length(vec2(p.x, p.y - 2.55));
    float ang = atan(p.y - 2.55, p.x);
    out_ += smoothstep(1.08, 0.95, rr) * 1.15 * face;                    // rose glow
    out_ += smoothstep(0.7, 0.95, 0.5 + 0.5 * sin(ang * 18.0))           // sunburst
          * smoothstep(2.15, 1.7, rr) * smoothstep(1.25, 1.45, rr) * 0.8 * face;
    for (int i = 0; i < 3; i++) {
        float by = (i == 0) ? 4.15 : ((i == 1) ? 1.32 : -0.15);
        float c = abs(fract(p.x * 1.6 + abs(p.y - by) * 2.6) - 0.5);
        out_ += smoothstep(0.10, 0.03, c) * smoothstep(0.17, 0.11, abs(p.y - by)) * face;
    }
    float dia = smoothstep(0.05, 0.02,
        abs(abs(fract(p.x * 1.3 + p.y * 1.3) - 0.5)
          + abs(fract(p.x * 1.3 - p.y * 1.3) - 0.5) - 0.33));
    out_ += dia * 0.35 * face * step(1.7, abs(p.x));
    // portal outlines
    for (int i = 0; i < 3; i++) {
        float cx = (i == 0) ? 0.0 : ((i == 1) ? 1.95 : -1.95);
        float w  = (i == 0) ? 0.82 : 0.55;
        float h  = (i == 0) ? 0.1 : -0.5;
        float top = h - abs(p.x - cx) * 1.15;
        float edge = min(abs(abs(p.x - cx) - (w + 0.10)), abs(p.y - (top + 0.10)));
        out_ += smoothstep(0.05, 0.015, edge) * face
              * step(-3.0, p.y) * (1.0 - step(h + 0.15, p.y));
    }
    // plaza sunburst
    float gr = length(vec2(p.x, p.z - 2.0));
    float gang = atan(p.z - 2.0, p.x);
    out_ += (smoothstep(0.72, 0.95, 0.5 + 0.5 * sin(gang * 16.0))
             * smoothstep(6.5, 4.5, gr) * 0.5
             + smoothstep(0.06, 0.02, abs(gr - 3.4))) * step(0.9, n.y);
    return clamp(out_, 0.0, 1.5);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    vec3 gold = vec3(1.00, 0.76, 0.28);

    float sway = sin(iTime * 0.11) * 2.6;
    vec3 ro = vec3(sway, 0.4 + sin(iTime * 0.07) * 0.5, 14.5);
    vec3 ta = vec3(0.0, 1.3, 0.0);
    vec3 fwd = normalize(ta - ro);
    vec3 right = normalize(cross(fwd, vec3(0.0, 1.0, 0.0)));
    vec3 up = cross(right, fwd);
    vec3 rd = normalize(uv.x * right + uv.y * up + 1.25 * fwd);

    float dist = 0.0;
    bool hit = false;
    for (int i = 0; i < 170; i++) {
        vec2 m = map(ro + rd * dist);
        if (m.x < 0.0012 * (1.0 + dist)) { hit = true; break; }
        dist += max(m.x, 0.0008) * 0.9;
        if (dist > 60.0) break;
    }

    vec3 col;
    if (hit) {
        vec3 p = ro + rd * dist;
        vec3 n = calcNormal(p);
        float fres = pow(1.0 - abs(dot(n, rd)), 3.2);
        float light = clamp(dot(n, normalize(vec3(0.0, 0.6, 0.8))), 0.0, 1.0);
        vec3 stone = vec3(0.018, 0.015, 0.012) * (0.4 + light * 1.6);
        if (n.y > 0.9 && p.y < -2.9) stone *= 0.35;   // plaza stays dark
        float fog = exp(-dist * 0.012);
        col = (stone + gold * fres * 0.85 + gold * deco(p, n) * 0.8) * fog
            + vec3(0.06, 0.042, 0.012) * (1.0 - fog);
    } else {
        col = vec3(0.05, 0.036, 0.01) * clamp(0.55 - uv.y, 0.0, 1.0);
        col += gold * exp(-length(uv - vec2(0.0, 0.18)) * 2.4) * 0.30;
    }
    col *= 1.0 - 0.35 * smoothstep(0.5, 1.1, length(uv));
    fragColor = vec4(col, 1.0);
}
