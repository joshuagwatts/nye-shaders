// HOLOWATTS — Fractal Cathedral (raymarched)
// Shadertoy / HoloMultiLoader image pass. Infinite gothic nave:
// pointed-arch vault, columns, blind arcade, and ribs that recurse
// at 1x / 1/2x / 1/4x scale down the whole hall — the fractal formula
// is the architecture repeating itself. Black stone, gold trim.
// Camera dollies forward forever. No textures.

float archCurve(vec2 p) {
    // pointed arch: two arcs, centers offset -/+0.9, springing y=1.6
    float cx = -sign(p.x) * 0.9;
    return abs(length(vec2(p.x - cx, p.y - 1.6)) - 3.1);
}

vec2 map(vec3 p) {
    float dArch = archCurve(p.xy);

    // vault shell
    float dVault = (p.y > 1.2) ? dArch - 0.30 : 1e5;

    // side walls with pointed-arch window cutouts (bay period 3)
    float dWall = 2.2 - abs(p.x);
    if (p.y >= 2.4) dWall = 1e5;
    float qz = mod(p.z, 3.0) - 1.5;
    float win = max(abs(qz) - 0.55, p.y - (1.5 - abs(qz) * 1.1));
    win = max(win, -1.2 - p.y);
    dWall = max(dWall, -win);

    // columns at bay boundaries
    float cz = mod(p.z + 1.5, 3.0) - 1.5;
    float dCol = max(length(vec2(abs(p.x) - 2.05, cz)) - 0.30,
                     abs(p.y - 0.1) - 2.1);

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
                  min(min(dRib, dRib2), min(dRib3, arcade)));
    float trap = min(min(abs(cz), abs(cz2) * 1.4), abs(cz3) * 2.0);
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

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    vec3 gold = vec3(1.00, 0.76, 0.28);

    // camera: slow dolly down the nave, gentle sway, looking up the vault
    vec3 ro = vec3(sin(iTime * 0.21) * 0.35, 0.1 + sin(iTime * 0.17) * 0.12,
                   iTime * 0.55);
    vec3 ta = ro + vec3(sin(iTime * 0.13) * 0.4, 0.65, 6.0);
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
    if (hit) {
        vec3 p = ro + rd * dist;
        vec3 n = calcNormal(p);
        float fres = pow(1.0 - abs(dot(n, rd)), 3.2);
        float light = clamp(dot(n, normalize(vec3(0.0, 0.6, 0.8))), 0.0, 1.0);
        vec3 stone = vec3(0.018, 0.015, 0.012) * (0.4 + light * 1.6);
        vec3 trim = gold * fres * 0.85;
        vec3 ribGlow = gold * exp(-trap * 7.0) * step(1.0, p.y) * 0.4;
        float fog = exp(-dist * 0.055);
        col = (stone + trim + ribGlow) * fog
            + vec3(0.06, 0.042, 0.012) * (1.0 - fog);
    } else {
        // gold light through the windows + rose glow at the vanishing point
        col = gold * (0.35 + 0.75 * clamp(0.6 - uv.y, 0.0, 1.0));
        col += gold * exp(-length(uv - vec2(0.0, 0.12)) * 2.6) * 0.9;
    }

    col *= 1.0 - 0.35 * smoothstep(0.5, 1.1, length(uv));
    fragColor = vec4(col, 1.0);
}
