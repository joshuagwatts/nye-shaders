// HOLOWATTS — Deco Mandala Nave (flagship)
// Terraced vault, stepped-arch window frames, fluted columns with
// stacked-ring capitals, cornice terraces, and mandala medallions
// overhead and underfoot — temple-ceiling geometry in art-deco notes.
// Shadertoy / HoloMultiLoader image pass. Infinite gothic nave:
// pointed-arch vault, columns, blind arcade, and ribs that recurse
// at 1x / 1/2x / 1/4x scale down the whole hall — the fractal formula
// is the architecture repeating itself. Black stone, gold trim.
// Camera dollies forward forever. Art-deco gold inlay on floor
// (sunburst medallions, chevron borders), vault (fan medallions,
// stepped bands) and walls (chevron frieze, window fans, diamonds).

float gCamZ;
float archCurve(vec2 p) {
    // pointed arch: two arcs, centers offset -/+0.9, springing y=1.6
    float cx = -sign(p.x) * 0.9;
    return abs(length(vec2(p.x - cx, p.y - 1.6)) - 3.1);
}

vec2 map(vec3 p) {
    float dArch = archCurve(p.xy);

    // vault shell
    float terr = floor((dArch + 0.30) / 0.16) * 0.16;
    float dVault = (p.y > 1.2) ? terr - 0.02 : 1e5;

    // side walls with pointed-arch window cutouts (bay period 3)
    float dWall = 2.2 - abs(p.x);
    if (p.y >= 2.4) dWall = 1e5;
    float qz = mod(p.z, 3.0) - 1.5;
    float win = max(abs(qz) - 0.55, p.y - (1.5 - abs(qz) * 1.1));
    win = max(win, -1.2 - p.y);
    dWall = max(dWall, -win);

    // columns at bay boundaries
    float cz = mod(p.z + 1.5, 3.0) - 1.5;
    float flute = 0.03 * sin(atan(cz, abs(p.x) - 2.05) * 12.0);
    float dCol = max(length(vec2(abs(p.x) - 2.05, cz)) - 0.30 - flute,
                     abs(p.y - 0.1) - 2.1);
    float rings = 1e5;
    for (int i = 0; i < 4; i++) {
        float r = 0.30 + 0.09 * float(4 - i);
        rings = min(rings, max(length(vec2(abs(p.x) - 2.05, cz)) - r,
                               abs(p.y - (1.55 + 0.17 * float(i))) - 0.085));
        rings = min(rings, max(length(vec2(abs(p.x) - 2.05, cz)) - r,
                               abs(p.y + 1.95 - 0.17 * float(i)) - 0.085));
    }
    float frames = 1e5;
    for (int i = 0; i < 3; i++) {
        float s = (i == 0) ? 0.14 : ((i == 1) ? 0.30 : 0.48);
        float f = max(abs(qz) - (0.55 + s), p.y - (1.5 + s * 1.4 - abs(qz) * 1.1));
        f = max(f, -1.2 - p.y);
        float frame = max(abs(f), abs(abs(p.x) - (2.2 - 0.05 * float(i))) - 0.05) - 0.045;
        if (p.y < 2.6) frames = min(frames, frame);
    }
    float cor = 1e5;
    for (int i = 0; i < 3; i++) {
        cor = min(cor, max(abs(abs(p.x) - (2.10 + 0.07 * float(i))) - 0.06,
                           abs(p.y - (2.05 + 0.16 * float(i))) - 0.08));
    }
    float boss = length(vec2(length(vec2(p.x, cz)), p.y - 4.42)) - 0.20;

    // ribs — the fractal recursion: same arch at 1x, 1/2x, 1/4x bay scale
    float cz2 = mod(p.z + 0.75, 1.5) - 0.75;
    float cz3 = mod(p.z + 0.375, 0.75) - 0.375;
    float dRib  = (p.y > 1.0) ? length(vec2(dArch, cz))  - 0.170 : 1e5;
    float dRib2 = (p.y > 1.0) ? length(vec2(dArch, cz2)) - 0.085 : 1e5;
    float dRib3 = (p.y > 1.0) ? length(vec2(dArch, cz3)) - 0.045 : 1e5;

    // blind arcade on the walls (sub-arches between windows)
    float az = mod(p.z, 1.5) - 0.75;
    float arcade = length(vec2(max(abs(az) - 0.30, p.y - (0.9 - abs(az) * 0.9)),
                               abs(p.x) - 2.2)) - 0.05;
    if (p.y <= -1.4 || p.y >= 1.2) arcade = 1e5;

    float dFloor = p.y + 2.0;

    float d = min(min(min(dVault, dWall), min(dCol, dFloor)),
                  min(min(dRib, dRib2),
                      min(dRib3, min(frames, min(rings, min(cor, boss))))));
    float trap = min(min(abs(cz), abs(cz2) * 1.4), abs(cz3) * 2.0);
    d = min(d, (gCamZ + 30.0) - p.z);
    return vec2(d, trap);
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
    float qz = mod(p.z, 3.0) - 1.5;
    float out_ = 0.0;
    // FLOOR: sunburst medallion per bay + rings + chevron borders + diamonds
    float r = length(vec2(p.x, qz * 1.35));
    float ang = atan(qz * 1.35, p.x);
    float rays = smoothstep(0.72, 0.95, 0.5 + 0.5 * sin(ang * 18.0))
               * smoothstep(1.55, 1.30, r) * smoothstep(0.16, 0.30, r);
    float rings = smoothstep(0.035, 0.0, abs(r - 1.52))
                + smoothstep(0.028, 0.0, abs(r - 1.02))
                + smoothstep(0.022, 0.0, abs(r - 0.42));
    float chev = smoothstep(0.65, 0.95, 0.5 + 0.5 * sin((p.z * 2.0 + abs(p.x) * 2.6) * 6.28318));
    float strip = smoothstep(0.14, 0.05, abs(abs(p.x) - 1.80)) * chev;
    float dia = smoothstep(0.055, 0.02,
        abs(abs(fract(p.x * 1.4 + p.z * 1.4) - 0.5)
          + abs(fract(p.x * 1.4 - p.z * 1.4) - 0.5) - 0.34));
    out_ += (rays * 0.85 + rings + strip + dia * 0.35) * step(0.9, n.y);
    // VAULT: fan medallion per bay + stepped springing bands + apex chevrons
    float fr = length(vec2(p.x * 0.82, qz));
    float fang = atan(qz, p.x * 0.82);
    float fan = smoothstep(0.68, 0.95, 0.5 + 0.5 * sin(fang * 14.0))
              * smoothstep(1.52, 1.22, fr) * smoothstep(0.14, 0.28, fr);
    float fanRings = smoothstep(0.035, 0.0, abs(fr - 1.48))
                   + smoothstep(0.028, 0.0, abs(fr - 0.82))
                   + smoothstep(0.022, 0.0, abs(fr - 0.36));
    float band = smoothstep(0.11, 0.04, abs(abs(p.x) - 1.98))
               * smoothstep(0.55, 0.9, 0.5 + 0.5 * sin(p.z * 12.566));
    float apex = smoothstep(0.07, 0.02, abs(p.x))
               * smoothstep(0.6, 0.92, 0.5 + 0.5 * sin(p.z * 6.28318));
    out_ += (fan * 0.8 + fanRings + band + apex * 0.8)
          * step(1.2, p.y) * (1.0 - step(0.9, n.y));
    // WALLS: chevron frieze + sunburst fan over window + diamond inlay
    float c = abs(fract(p.z * 1.5 + abs(p.y - 2.02) * 2.4) - 0.5);
    float frieze = smoothstep(0.09, 0.03, c) * smoothstep(0.24, 0.18, abs(p.y - 2.02))
                 + smoothstep(0.025, 0.0, abs(p.y - 2.28))
                 + smoothstep(0.025, 0.0, abs(p.y - 1.76));
    float wr = length(vec2(qz, (p.y - 1.62) * 1.25));
    float wang = atan(p.y - 1.62, qz);
    float wfan = smoothstep(0.7, 0.95, 0.5 + 0.5 * sin(wang * 12.0))
               * smoothstep(0.62, 0.48, wr) * smoothstep(0.08, 0.16, wr)
               * step(1.55, p.y);
    float wdia = smoothstep(0.05, 0.02,
        abs(abs(fract(p.z) - 0.5) + abs(fract(p.y + 2.0) - 0.5) - 0.33));
    out_ += (frieze + wfan * 0.9 + wdia * 0.4 * (1.0 - step(1.7, p.y)))
          * step(0.85, abs(n.x));
    return clamp(out_, 0.0, 1.4);
}

float mandala(vec2 uv) {
    float r = length(uv);
    float a = atan(uv.y, uv.x);
    float outm = 0.0;
    outm += smoothstep(0.02, 0.0, abs(r - 0.18));
    outm += smoothstep(0.025, 0.0, abs(r - 0.42));
    outm += smoothstep(0.03, 0.0, abs(r - 0.68));
    outm += smoothstep(0.035, 0.0, abs(r - 0.95));
    outm += smoothstep(0.04, 0.0, abs(r - 1.22));
    outm += smoothstep(0.55, 0.92, 0.5 + 0.5 * sin(a * 16.0))
          * smoothstep(1.22, 0.95, r) * smoothstep(0.16, 0.34, r) * 0.9;
    outm += smoothstep(0.6, 0.95, 0.5 + 0.5 * sin(a * 32.0 + 0.4))
          * smoothstep(0.66, 0.44, r) * smoothstep(0.10, 0.24, r) * 0.8;
    outm += smoothstep(0.05, 0.015,
            abs(abs(fract(uv.x * 2.2 + uv.y * 2.2) - 0.5)
              + abs(fract(uv.x * 2.2 - uv.y * 2.2) - 0.5) - 0.34))
          * smoothstep(1.25, 1.05, r) * 0.5;
    outm += smoothstep(0.6, 0.95, 0.5 + 0.5 * sin(a * 24.0))
          * smoothstep(0.06, 0.02, abs(r - 1.08));
    return outm;
}
float mandalaCeil(vec3 p, vec3 n) {
    float qz = mod(p.z, 3.0) - 1.5;
    float ceil = mandala(vec2(p.x * 1.05, qz * 1.25)) * step(1.5, p.y) * 1.35;
    float floorM = mandala(vec2(p.x * 0.9, qz * 1.15)) * step(0.9, n.y) * 0.8;
    float cx = -sign(p.x) * 0.9;
    float dArch = abs(length(vec2(p.x - cx, p.y - 1.6)) - 3.1);
    float stepEdge = smoothstep(0.035, 0.0, abs(mod(dArch + 0.30, 0.16) - 0.02))
                   * step(1.2, p.y) * 0.35;
    return ceil + floorM + stepEdge;
}



vec3 roseWall(vec3 p, float t, vec3 gold) {
    float x = p.x, y = p.y;
    float hw = y < 1.4 ? 1.7 : 1.7 * clamp(1.0 - pow((y - 1.4) / 2.2, 1.6), 0.0, 1.0);
    float inside = smoothstep(0.06, -0.02, abs(x) - hw) * smoothstep(-1.15, -1.05, y);
    float colI = floor((x + 1.7) / 0.425);
    float rowI = floor((y + 1.1) / 0.55);
    float cell = sin(colI * 12.9898 + rowI * 78.233 + t * 0.7);
    float hue = 0.5 + 0.5 * cell;
    vec3 col = mix(vec3(1.00, 0.68, 0.18), vec3(0.92, 0.42, 0.08), hue);
    col = mix(col, vec3(1.00, 0.85, 0.45), smoothstep(0.65, 0.95, hue));
    float lead = smoothstep(0.035, 0.012, abs(mod(x + 1.7, 0.425) - 0.2125));
    lead += smoothstep(0.035, 0.012, abs(mod(y + 1.1, 0.55) - 0.275));
    lead += smoothstep(0.07, 0.03, abs(x));
    lead += smoothstep(0.09, 0.03, abs(abs(x) - hw + 0.05));
    lead += smoothstep(0.05, 0.02, abs(length(vec2(x, y - 2.55)) - 0.34));
    lead += smoothstep(0.05, 0.02, abs(length(vec2(x + 0.75, y - 1.95)) - 0.34));
    lead += smoothstep(0.05, 0.02, abs(length(vec2(x - 0.75, y - 1.95)) - 0.34));
    col *= (0.55 + hue * 0.75) * (1.0 - clamp(lead, 0.0, 1.0) * 0.88);
    return col * inside * 1.5 + gold * 0.06 * (1.0 - inside);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    vec3 gold = vec3(1.00, 0.76, 0.28);

    // camera: slow dolly down the nave, gentle sway, looking up the vault
    vec3 ro = vec3(sin(iTime * 0.21) * 0.35, 0.1 + sin(iTime * 0.17) * 0.12,
                   iTime * 0.55);
    vec3 ta = ro + vec3(sin(iTime * 0.13) * 0.4, 1.25, 6.0);
    gCamZ = ro.z;
    vec3 fwd = normalize(ta - ro);
    vec3 right = normalize(cross(fwd, vec3(0.0, 1.0, 0.0)));
    vec3 up = cross(right, fwd);
    vec3 rd = normalize(uv.x * right + uv.y * up + 1.25 * fwd);

    float dist = 0.0;
    float trap = 0.0;
    bool hit = false;
    for (int i = 0; i < 160; i++) {
        vec2 m = map(ro + rd * dist);
        if (m.x < 0.0012 * (1.0 + dist)) { hit = true; trap = m.y; break; }
        dist += max(m.x, 0.001) * 0.9;
        if (dist > 40.0) break;
    }

    vec3 col;
    if (hit && ro.z + rd.z * dist > gCamZ + 29.0) {
        col = roseWall(ro + rd * dist, iTime, gold);
    } else if (hit) {
        vec3 p = ro + rd * dist;
        vec3 n = calcNormal(p);
        float fres = pow(1.0 - abs(dot(n, rd)), 3.2);
        float light = clamp(dot(n, normalize(vec3(0.0, 0.6, 0.8))), 0.0, 1.0);
        vec3 stone = vec3(0.018, 0.015, 0.012) * (0.4 + light * 1.6);
        vec3 trim = gold * fres * 0.85;
        vec3 ribGlow = gold * exp(-trap * 7.0) * step(1.0, p.y) * 0.4;
        float fog = exp(-dist * 0.055);
        col = (stone + trim + ribGlow + gold * (deco(p, n) * 0.28 + mandalaCeil(p, n))) * fog
            + vec3(0.06, 0.042, 0.012) * (1.0 - fog);
    } else {
        // gold light through the windows + rose glow at the vanishing point
        col = gold * (0.35 + 0.75 * clamp(0.6 - uv.y, 0.0, 1.0));
    }

    col *= 1.0 - 0.35 * smoothstep(0.5, 1.1, length(uv));
    fragColor = vec4(col, 1.0);
}
