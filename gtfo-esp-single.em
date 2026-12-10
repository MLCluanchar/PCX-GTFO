namespace eui {
struct Theme {
    color window_bg, title_bg, widget_bg, widget_hover, border;
    color text, text_muted, accent, accent_text;
    color sidebar, accent2;
    color surface, raised;
    color success, warning, danger, info;
    bool dark = true;
    float64 window_rounding = 8.0;
    float64 rounding = 6.0;
    float64 padding = 12.0;
    float64 gap = 8.0;
    float64 row_height = 28.0;
    float64 title_height = 34.0;
    float64 font_px = 15.0;
};
Theme theme;
bool theme_chosen = false;
color hex_color(uint64 v) {
    return color(static_cast<uint8>((v >> 16) & 255), static_cast<uint8>((v >> 8) & 255), static_cast<uint8>(v & 255), 255);
}
void theme_status() {
    theme.success = hex_color(theme.dark ? 0x3DD68C : 0x0E9F5E);
    theme.warning = hex_color(theme.dark ? 0xF5B83D : 0xC27C00);
    theme.danger = hex_color(theme.dark ? 0xFF5D6C : 0xD62839);
    theme.info = hex_color(theme.dark ? 0x5BA8FF : 0x1F6FEB);
}
void theme_dark() {
    theme_chosen = true;
    theme.sidebar = color(18, 20, 24, 255);
    theme.accent2 = color(125, 211, 252, 255);
    theme.window_bg = color(24, 26, 31, 245);
    theme.title_bg = color(32, 35, 42, 255);
    theme.widget_bg = color(42, 46, 55, 255);
    theme.widget_hover = color(54, 59, 70, 255);
    theme.border = color(64, 70, 83, 255);
    theme.text = color(232, 235, 241, 255);
    theme.text_muted = color(150, 157, 171, 255);
    theme.accent = color(96, 165, 250, 255);
    theme.accent_text = color(12, 18, 28, 255);
    theme.surface = color(33, 36, 43, 255);
    theme.raised = color(38, 42, 50, 255);
    theme.dark = true;
    theme_status();
}
void theme_light() {
    theme_chosen = true;
    theme.sidebar = color(236, 238, 242, 255);
    theme.accent2 = color(14, 116, 144, 255);
    theme.window_bg = color(246, 247, 249, 250);
    theme.title_bg = color(234, 236, 240, 255);
    theme.widget_bg = color(224, 227, 233, 255);
    theme.widget_hover = color(210, 214, 222, 255);
    theme.border = color(190, 195, 205, 255);
    theme.text = color(28, 31, 38, 255);
    theme.text_muted = color(104, 111, 125, 255);
    theme.accent = color(37, 99, 235, 255);
    theme.accent_text = color(255, 255, 255, 255);
    theme.surface = color(238, 240, 244, 255);
    theme.raised = color(255, 255, 255, 255);
    theme.dark = false;
    theme_status();
}
const int64 THEME_COUNT = 8;
const std::string THEME_NAMES[8] = {"Graphite", "Porcelain", "Matrix", "Neon", "Amber", "Glacier", "Crimson", "Aurora"};
const uint64 THEME_HEX[64] = {
    0x212121, 0x171717, 0x2A2A2A, 0x2F2F2F, 0xECECEC, 0xECECEC, 0x0D0D0D, 0x8AB4FF,
    0xFFFFFF, 0xF9F9F9, 0xF3F3F3, 0xFFFFFF, 0x0D0D0D, 0x0D0D0D, 0xFFFFFF, 0x3E63DD,
    0x07110B, 0x050C08, 0x0C1A12, 0x102219, 0xD8FFE5, 0x00F06A, 0x00160A, 0x7DFFB3,
    0x0E0A16, 0x0A0711, 0x171126, 0x1D152E, 0xF3EBFF, 0xFF3FD8, 0x1C0018, 0x2EE6FF,
    0x120D05, 0x0D0903, 0x1C150A, 0x231A0C, 0xFFEBC2, 0xFFB000, 0x1A1000, 0xFF6A3D,
    0x0B1220, 0x080E19, 0x111B2D, 0x162236, 0xE6F0FF, 0x5AA9FF, 0x001326, 0x7CF5FF,
    0x140A0B, 0x0E0607, 0x1E1012, 0x251416, 0xFFE8EA, 0xFF3B55, 0x1A0005, 0xFF9F43,
    0x0F0D1A, 0x0B0914, 0x171428, 0x1D1932, 0xEEEAFF, 0x9D7BFF, 0x0D0620, 0x3EE6C1
};
color theme_blend(color a, color b, float64 t) {
    return color(static_cast<uint8>(a.r + (static_cast<float64>(b.r) - a.r) * t + 0.5),
                 static_cast<uint8>(a.g + (static_cast<float64>(b.g) - a.g) * t + 0.5),
                 static_cast<uint8>(a.b + (static_cast<float64>(b.b) - a.b) * t + 0.5), 255);
}
void theme_cipher(int64 index) {
    if (index < 0 || index >= THEME_COUNT) index = 0;
    theme_chosen = true;
    uint64 at = static_cast<uint64>(index) * 8;
    color canvas = hex_color(THEME_HEX[at]), surface = hex_color(THEME_HEX[at + 2]), raised = hex_color(THEME_HEX[at + 3]);
    color ink = hex_color(THEME_HEX[at + 4]);
    theme.window_bg = canvas;
    theme.title_bg = canvas;
    theme.sidebar = hex_color(THEME_HEX[at + 1]);
    theme.surface = surface;
    theme.raised = raised;
    theme.dark = index != 1;
    theme_status();
    theme.widget_bg = theme_blend(raised, ink, 0.04);
    theme.widget_hover = theme_blend(raised, ink, 0.12);
    theme.border = theme_blend(canvas, ink, 0.10);
    theme.text = theme_blend(canvas, ink, 0.92);
    theme.text_muted = theme_blend(canvas, ink, 0.64);
    theme.accent = hex_color(THEME_HEX[at + 5]);
    theme.accent_text = hex_color(THEME_HEX[at + 6]);
    theme.accent2 = hex_color(THEME_HEX[at + 7]);
    theme.rounding = 12.0;
    theme.window_rounding = 24.0;
    theme.padding = 12.0;
    theme.gap = 8.0;
    theme.row_height = 30.0;
    theme.title_height = 48.0;
    theme.font_px = 15.5;
}
const uint64 SALT_VEL = 0xe726d6c39e2df556ULL, SALT_GROUP = 0x61240e936de4ec01ULL, SALT_SHOWN = 0x701f5c4b401f5cf5ULL, SALT_IND = 0xfb965de95e398c02ULL;
const uint64 GOLDEN = 0x9e3779b97f4a7c15ULL;
const uint64 SALT_X = 0x01ce58482ccba472ULL, SALT_Y = 0xe55c6c8e4702794bULL, SALT_SCROLL = 0x8b303251829d3cb1ULL, SALT_ANIM = 0x4d7eff78b11e75afULL,
             SALT_OPEN = 0xd89473f7828e56adULL, SALT_CONTENT = 0xf06ce9d594670f71ULL;
int64 font = 0;
bool themed = false;
vec2 mouse;
bool mouse_down = false, mouse_was_down = false, mouse_pressed = false, mouse_released = false;
float64 scroll_delta = 0.0, dt = 0.016;
uint64 now = 0, last_frame = 0;
uint64 active_id = 0;
uint64 focus_id = 0;
uint64 listen_id = 0;
bool input_blocked = false;
bool disabled = false;
uint64 modal_id = 0;
int64 overlay_routine_id = -1;
uint64 overlay_last = 0;
bool right_down = false, right_was_down = false, right_pressed = false, mouse_double = false;
uint64 last_press = 0;
float64 mouse_dx = 0.0, last_mouse_x = 0.0;
float64 last_x = 0, last_y = 0, last_w = 0, last_h = 0;
bool same_pending = false;
float64 same_gap = 8.0;
float64 time_scale = 1.0, clock_s = 0.0, real_dt = 0.016;
bool paused = false, step_pending = false;
bool keys_polling = false;
bool key_prev[256], key_edge[256];
std::unordered_map<uint64, float64> store;
bool row_pending = false;
float64 row_slot_x = 0, row_slot_w = 0, row_slot_cy = 0;
int64 row_index = 0;
uint64 win_id = 0;
float64 win_x = 0, win_y = 0, win_w = 0, win_h = 0;
float64 cur_x = 0, cur_y = 0, cur_w = 0, content_top = 0;
float64 clip_top = 0, clip_bottom = 0;
bool in_window = false, win_drawn = false;
float64 drag_off_x = 0, drag_off_y = 0;
layer_t host_layer;
frame_t host_frame;
widget_t host_widget;
bool host_registered = false, use_host = false;
bool popup_open = false, popup_opened_now = false, popup_has_result = false, sub_shown = false;
uint64 popup_id = 0, popup_result_id = 0;
int64 popup_selected = 0, popup_result = 0, popup_kind = 0, popup_sub = -1;
float64 popup_x = 0, popup_y = 0, popup_w = 0, popup_h = 0, popup_draw_w = 0;
float64 sub_x = 0, sub_y = 0, sub_w = 0, sub_h = 0;
std::vector<std::string> popup_items, popup_keys, popup_icons;
std::vector<int64> popup_flags, popup_parents;
color pick_color;
int64 ramp_across = 0, ramp_down = 0;
float64 clampf(float64 v, float64 lo, float64 hi) { return v < lo ? lo : (v > hi ? hi : v); }
color mix(color a, color b, float64 t) {
    t = clampf(t, 0.0, 1.0);
    return color(static_cast<uint8>(a.r + (static_cast<float64>(b.r) - a.r) * t + 0.5),
                 static_cast<uint8>(a.g + (static_cast<float64>(b.g) - a.g) * t + 0.5),
                 static_cast<uint8>(a.b + (static_cast<float64>(b.b) - a.b) * t + 0.5),
                 static_cast<uint8>(a.a + (static_cast<float64>(b.a) - a.a) * t + 0.5));
}
uint64 hash(const std::string& s, uint64 seed) {
    uint64 h = 0xcbf29ce484222325ULL ^ seed;
    for (uint64 i = 0; i < s.size(); i += 1) {
        h ^= static_cast<uint64>(s[i]) & 0xff;
        h *= 0x100000001b3ULL;
    }
    return h == 0 ? 1 : h;
}
std::string visible(const std::string& label) {
    for (uint64 i = 0; i + 1 < label.size(); i += 1)
        if (label[i] == '#' && label[i + 1] == '#') return label.substr(0, i);
    return label;
}
float64 sget(uint64 key, float64 init) {
    if (store.count(key) == 0) { store[key] = init; return init; }
    return store[key];
}
void sset(uint64 key, float64 v) { store[key] = v; }
std::unordered_map<uint64, uint64> spring_seen;
uint64 spring_swept = 0, live_us = 0;
void spring_sweep() {
    if (live_us < spring_swept + 10000000) return;
    spring_swept = live_us;
    std::vector<uint64> stale;
    for (auto item : spring_seen)
        if (live_us > item.second + 120000000) stale.push_back(item.first);
    for (uint64 i = 0; i < stale.size(); i += 1) {
        store.erase(stale[i]);
        store.erase(stale[i] ^ SALT_ANIM ^ SALT_VEL);
        spring_seen.erase(stale[i]);
    }
}
float64 spring(uint64 id, float64 target, float64 response, float64 damping) {
    uint64 kv = id ^ SALT_ANIM, kvel = id ^ SALT_VEL;
    spring_seen[kv] = live_us;
    float64 x = sget(kv, target) - target, vel = sget(kvel, 0.0);
    if (fabs(x) < 0.0005 && fabs(vel) < 0.0005) { sset(kv, target); sset(kvel, 0.0); return target; }
    float64 w = 6.283185307 / response, nx, nv;
    if (damping >= 1.0) {
        float64 c = vel + w * x, e = exp(-w * dt);
        nx = (x + c * dt) * e;
        nv = (vel - c * w * dt) * e;
    } else {
        float64 a = damping * w, wd = w * sqrt(1.0 - damping * damping), e = exp(-a * dt);
        float64 b = (vel + a * x) / wd, cs = cos(wd * dt), sn = sin(wd * dt);
        nx = e * (x * cs + b * sn);
        nv = e * ((b * wd - a * x) * cs - (a * b + x * wd) * sn);
    }
    sset(kv, target + nx);
    sset(kvel, nv);
    return target + nx;
}
void spring_reset(uint64 id, float64 v) {
    spring_seen[id ^ SALT_ANIM] = live_us;
    sset(id ^ SALT_ANIM, v);
    sset(id ^ SALT_VEL, 0.0);
}
float64 spring_snappy(uint64 id, float64 target) { return spring(id, target, 0.22, 1.0); }
float64 spring_smooth(uint64 id, float64 target) { return spring(id, target, 0.34, 1.0); }
float64 spring_bouncy(uint64 id, float64 target) { return spring(id, target, 0.42, 0.72); }
float64 appear(uint64 key) {
    if (store.count(key ^ SALT_ANIM) == 0) spring_reset(key, 0.0);
    return clampf(spring(key, 1.0, 0.30, 1.0), 0.0, 1.0);
}
float64 anim(uint64 id, float64 target, float64 speed) { return spring_snappy(id, target); }
std::string format_number(float64 v, int64 decimals) {
    bool negative = v < 0;
    if (negative) v = -v;
    uint64 scale = 1;
    for (int64 i = 0; i < decimals; i += 1) scale *= 10;
    uint64 n = static_cast<uint64>(v * static_cast<float64>(scale) + 0.5);
    std::string out = std::to_string(n / scale);
    if (decimals > 0) {
        std::string frac = std::to_string(n % scale);
        while (static_cast<int64>(frac.size()) < decimals) frac = "0" + frac;
        out += "." + frac;
    }
    return negative && n != 0 ? "-" + out : out;
}
float64 global_alpha = 1.0;
color faded(color c) {
    if (global_alpha >= 0.999) return c;
    return color(c.r, c.g, c.b, static_cast<uint8>(c.a * clampf(global_alpha, 0.0, 1.0)));
}
void fill(float64 x, float64 y, float64 w, float64 h, color c, float64 rounding) {
    x = floor(x + 0.5);
    y = floor(y + 0.5);
    render::draw_rect_filled(vec2(x, y), vec2(w, h), faded(c), rounding, 15);
}
void outline(float64 x, float64 y, float64 w, float64 h, color c, float64 rounding) {
    x = floor(x + 0.5);
    y = floor(y + 0.5);
    render::draw_rect(vec2(x, y), vec2(w, h), faded(c), 1.0, rounding, 15);
}
void line(vec2 a, vec2 b, color c, float64 thickness) { render::draw_line(a, b, faded(c), thickness); }
void circle(vec2 center, float64 radius, color c, float64 thickness, bool filled) {
    render::draw_circle(center, radius, faded(c), thickness, filled);
}
vec2 text_size(const std::string& s) { return render::get_text_size(font, s, theme.font_px); }
void text(const std::string& s, float64 x, float64 y, color c) {
    render::draw_text(s, vec2(floor(x + 0.5), floor(y + 0.5)), faded(c), font, 0, color(0, 0, 0, 0), 0.0, theme.font_px);
}
void text_in_row(const std::string& s, float64 x, float64 y, float64 h, color c) {
    text(s, x, y + (h - text_size(s).y) * 0.5, c);
}
bool in_rect(float64 x, float64 y, float64 w, float64 h) {
    return mouse.x >= x && mouse.x < x + w && mouse.y >= y && mouse.y < y + h;
}
bool hovered(float64 x, float64 y, float64 w, float64 h) {
    if (input_blocked || disabled || !in_rect(x, y, w, h)) return false;
    if (in_window && (mouse.y < clip_top || mouse.y >= clip_bottom)) return false;
    return true;
}
bool click_behavior(uint64 id, float64 x, float64 y, float64 w, float64 h, bool& hot, bool& held) {
    hot = hovered(x, y, w, h);
    if (hot && mouse_pressed && active_id == 0) active_id = id;
    held = active_id == id && mouse_down;
    bool clicked = false;
    if (active_id == id && mouse_released) { clicked = hot; active_id = 0; }
    return clicked;
}
bool key_hit(int64 code) { return code >= 0 && code < 256 && keys_polling && key_edge[code]; }
std::string key_name(int64 code) {
    if (code == 0) return "None";
    if ((code >= 0x30 && code <= 0x39) || (code >= 0x41 && code <= 0x5a)) return std::string(1, static_cast<char>(code));
    if (code >= 0x70 && code <= 0x7b) return "F" + std::to_string(code - 0x6f);
    if (code >= 0x60 && code <= 0x69) return "Num" + std::to_string(code - 0x60);
    if (code == 0x02) return "Mouse2";
    if (code == 0x04) return "Mouse3";
    if (code == 0x05) return "Mouse4";
    if (code == 0x06) return "Mouse5";
    if (code == 0x09) return "Tab";
    if (code == 0x0d) return "Enter";
    if (code == 0x10) return "Shift";
    if (code == 0x11) return "Ctrl";
    if (code == 0x12) return "Alt";
    if (code == 0x14) return "Caps";
    if (code == 0x20) return "Space";
    if (code == 0x2d) return "Insert";
    if (code == 0x2e) return "Delete";
    if (code == 0x24) return "Home";
    if (code == 0x23) return "End";
    if (code == 0x21) return "PgUp";
    if (code == 0x22) return "PgDn";
    if (code == 0x25) return "Left";
    if (code == 0x26) return "Up";
    if (code == 0x27) return "Right";
    if (code == 0x28) return "Down";
    return "Key " + std::to_string(code);
}
struct Style {
    color fill_a, fill_b;
    int64 paint = 0;
    float64 angle = 90.0;
    float64 r_tl = 0, r_tr = 0, r_br = 0, r_bl = 0;
    color stroke;
    float64 stroke_w = 0.0;
    color shadow;
    float64 shadow_blur = 0.0, shadow_x = 0.0, shadow_y = 0.0;
    float64 noise = 0.0;
    float64 glass = 0.0;
};
Style style_solid(color c, float64 radius) {
    Style s;
    s.fill_a = c;
    s.fill_b = c;
    s.stroke = color(0, 0, 0, 0);
    s.shadow = color(0, 0, 0, 0);
    s.r_tl = radius; s.r_tr = radius; s.r_br = radius; s.r_bl = radius;
    return s;
}
bool paint_enabled = true;
bool glass = false;
float64 glass_blur = 3.0;
bool paint_tried = false;
int64 paint_shader = 0, paint_buffer = 0, paint_sampler = 0, paint_blend = 0, paint_backdrop = 0;
std::unordered_map<uint64, int64> icon_tiles;
int64 icon_budget = 0;
int64 paint_white = 0;
uint64 paint_frame = 0, backdrop_frame = 0;
void shutdown() {
    if (paint_shader != 0) { render::destroy_shader(paint_shader); paint_shader = 0; }
    if (paint_buffer != 0) { render::destroy_vertex_buffer(paint_buffer); paint_buffer = 0; }
    if (paint_sampler != 0) { render::destroy_sampler(paint_sampler); paint_sampler = 0; }
    if (paint_blend != 0) { render::destroy_blend_state(paint_blend); paint_blend = 0; }
    if (paint_white != 0) { render::destroy_texture(paint_white); paint_white = 0; }
    if (ramp_across != 0) render::destroy_texture(ramp_across);
    if (ramp_down != 0) render::destroy_texture(ramp_down);
    ramp_across = 0;
    ramp_down = 0;
    for (auto item : icon_tiles)
        if (item.second != 0) render::destroy_texture(item.second);
    icon_tiles.clear();
    paint_backdrop = 0;
    backdrop_frame = 0;
    paint_tried = false;
}
bool paint_ready() { return paint_enabled && paint_shader != 0; }
void paint_setup() {
    if (paint_tried) return;
    paint_tried = true;
    std::string io = "float4 a:TEXCOORD0;float4 r:TEXCOORD1;float4 s:TEXCOORD2;float4 g:TEXCOORD3;float2 v:TEXCOORD4;float4 c0:COLOR0;float4 c1:COLOR1;float4 c2:COLOR2;float4 c3:COLOR3;};";
    std::string vs = "struct V{float2 p:POSITION;" + io + "struct O{float4 p:SV_POSITION;" + io;
    vs += "O main(V i){O o;o.p=float4(i.p,0,1);o.a=i.a;o.r=i.r;o.s=i.s;o.g=i.g;o.v=i.v;o.c0=i.c0;o.c1=i.c1;o.c2=i.c2;o.c3=i.c3;return o;}";
    std::string ps = "Texture2D scene:register(t0);SamplerState smp:register(s0);struct I{float4 p:SV_POSITION;" + io;
    ps += "float box(float2 p,float2 b,float4 r){r.xy=p.x>0.0?r.xy:r.zw;r.x=p.y>0.0?r.x:r.y;float2 q=abs(p)-b+r.x;return min(max(q.x,q.y),0.0)+length(max(q,0.0))-r.x;}";
    ps += "float grain(float2 p){return frac(sin(dot(p,float2(12.9898,78.233)))*43758.5453);}";
    ps += "float4 main(I i):SV_TARGET{float2 p=i.a.xy,hs=i.a.zw;float d=box(p,hs,i.r);float cover=saturate(0.5-d);";
    ps += "float t=0.0;if(i.g.z>1.5){t=saturate(length(p/hs));}else if(i.g.z>0.5){float2 dir=float2(cos(i.g.w),sin(i.g.w));t=saturate(dot(p,dir)/(abs(dir.x)*hs.x+abs(dir.y)*hs.y)*0.5+0.5);}";
    ps += "float4 f=lerp(i.c0,i.c1,t);";
    ps += "if(i.g.x>0.0&&cover>0.0){float2 uv=i.p.xy*i.v;float3 acc=float3(0,0,0);for(int y=-3;y<=3;y++)for(int x=-3;x<=3;x++)acc+=scene.SampleLevel(smp,uv+float2(x,y)*i.v*i.g.x,0).rgb;f.rgb=lerp(acc/49.0,f.rgb,f.a);f.a=1.0;}";
    ps += "f.rgb+=(grain(floor(i.p.xy))-0.5)*i.g.y;";
    ps += "float sw=i.s.x;float sm=sw>0.0?saturate(0.5-(abs(d+sw*0.5)-sw*0.5))*i.c2.a:0.0;";
    ps += "float3 inside=lerp(f.rgb,i.c2.rgb,sm);float ia=(f.a+(1.0-f.a)*sm)*cover;";
    ps += "float sh=0.0;if(i.s.y>0.0){float ds=box(p-i.s.zw,hs,i.r);sh=i.c3.a*(1.0-smoothstep(-i.s.y,i.s.y,ds));}";
    ps += "float oa=ia+sh*(1.0-ia);clip(oa-0.002);return float4((inside*ia+i.c3.rgb*sh*(1.0-ia))/oa,oa);}";
    paint_shader = render::create_shader(vs, ps,
        "POSITION:0:FLOAT2,TEXCOORD:0:FLOAT4,TEXCOORD:1:FLOAT4,TEXCOORD:2:FLOAT4,TEXCOORD:3:FLOAT4,TEXCOORD:4:FLOAT2,COLOR:0:FLOAT4,COLOR:1:FLOAT4,COLOR:2:FLOAT4,COLOR:3:FLOAT4");
    paint_buffer = render::create_vertex_buffer(144, 6, true);
    paint_sampler = render::create_sampler(1, 1, 1);
    paint_blend = render::create_blend_state(2, 3, 0, 1, 3, 0);
    std::vector<uint8> white;
    for (int64 i = 0; i < 4; i += 1) white.push_back(255);
    paint_white = render::create_texture(1, 1, white);
    if (paint_shader == 0 || paint_buffer == 0 || paint_sampler == 0 || paint_blend == 0 || paint_white == 0) {
        println("[eui] shader painter unavailable, using plain rectangles: " + render::get_last_render_error());
        shutdown();
        paint_tried = true;
    }
}
void push_color(std::vector<float32>& q, color c, float64 alpha) {
    q.push_back(static_cast<float32>(c.r / 255.0));
    q.push_back(static_cast<float32>(c.g / 255.0));
    q.push_back(static_cast<float32>(c.b / 255.0));
    q.push_back(static_cast<float32>(c.a / 255.0 * alpha));
}
bool paint_cut = false;
float64 paint_cut_top = 0.0, paint_cut_bottom = 0.0;
void paint_rect(float64 x, float64 y, float64 w, float64 h, const Style& s) {
    if (w <= 0.0 || h <= 0.0) return;
    if (!paint_ready()) {
        float64 radius = s.r_tl > s.r_br ? s.r_tl : s.r_br;
        fill(x, y, w, h, s.fill_a, radius);
        if (s.stroke_w > 0.0) outline(x, y, w, h, s.stroke, radius);
        return;
    }
    vec2 view = render::get_view_size();
    if (view.x <= 0.0 || view.y <= 0.0) return;
    float64 hw = w * 0.5, hh = h * 0.5, cx = x + hw, cy = y + hh;
    float64 limit = hw < hh ? hw : hh;
    float64 margin = 2.0;
    if (s.shadow_blur > 0.0) margin += s.shadow_blur + fabs(s.shadow_x) + fabs(s.shadow_y);
    float64 xs[6], ys[6];
    float64 y_lo = y - margin, y_hi = y + h + margin;
    if (paint_cut) {
        if (y_lo < paint_cut_top) y_lo = paint_cut_top;
        if (y_hi > paint_cut_bottom) y_hi = paint_cut_bottom;
        if (y_hi <= y_lo) return;
    }
    xs[0] = x - margin;     ys[0] = y_lo;
    xs[1] = x + w + margin; ys[1] = y_lo;
    xs[2] = x + w + margin; ys[2] = y_hi;
    xs[3] = xs[0]; ys[3] = ys[0];
    xs[4] = xs[2]; ys[4] = ys[2];
    xs[5] = x - margin;     ys[5] = y_hi;
    float64 alpha = clampf(global_alpha, 0.0, 1.0);
    bool glassy = s.glass > 0.0 && paint_backdrop != 0;
    std::vector<float32> quad;
    for (int64 i = 0; i < 6; i += 1) {
        quad.push_back(static_cast<float32>(xs[i] * 2.0 / view.x - 1.0));
        quad.push_back(static_cast<float32>(1.0 - ys[i] * 2.0 / view.y));
        quad.push_back(static_cast<float32>(xs[i] - cx));
        quad.push_back(static_cast<float32>(ys[i] - cy));
        quad.push_back(static_cast<float32>(hw));
        quad.push_back(static_cast<float32>(hh));
        quad.push_back(static_cast<float32>(clampf(s.r_br, 0.0, limit)));
        quad.push_back(static_cast<float32>(clampf(s.r_tr, 0.0, limit)));
        quad.push_back(static_cast<float32>(clampf(s.r_bl, 0.0, limit)));
        quad.push_back(static_cast<float32>(clampf(s.r_tl, 0.0, limit)));
        quad.push_back(static_cast<float32>(s.stroke_w));
        quad.push_back(static_cast<float32>(s.shadow_blur));
        quad.push_back(static_cast<float32>(s.shadow_x));
        quad.push_back(static_cast<float32>(s.shadow_y));
        quad.push_back(static_cast<float32>(glassy && alpha > 0.98 ? s.glass : 0.0));
        quad.push_back(static_cast<float32>(s.noise));
        quad.push_back(static_cast<float32>(s.paint));
        quad.push_back(static_cast<float32>(s.angle * 0.01745329252));
        quad.push_back(static_cast<float32>(1.0 / view.x));
        quad.push_back(static_cast<float32>(1.0 / view.y));
        push_color(quad, s.fill_a, alpha);
        push_color(quad, s.fill_b, alpha);
        push_color(quad, s.stroke, alpha);
        push_color(quad, s.shadow, alpha);
    }
    std::vector<float32> constants;
    render::custom_set_viewport(0, 0, view.x, view.y);
    render::custom_draw(paint_shader, paint_buffer, quad, 6, 0, paint_blend, paint_sampler, glassy ? paint_backdrop : paint_white, 0, 0, constants, 0);
    render::custom_restore_state();
}
void frame_surface(float64 x, float64 y, float64 w, float64 h, float64 title_h, float64 radius) {
    bool glassy = glass && paint_ready();
    if (glassy && backdrop_frame != paint_frame) {
        paint_backdrop = render::capture_backbuffer(0);
        backdrop_frame = paint_frame;
    }
    color base = theme.window_bg;
    Style body = style_solid(base, radius);
    body.paint = 1;
    body.fill_b = mix(base, color(0, 0, 0, base.a), 0.14);
    if (glassy) {
        body.fill_a = color(base.r, base.g, base.b, 150);
        body.fill_b = color(body.fill_b.r, body.fill_b.g, body.fill_b.b, 170);
        body.glass = glass_blur;
    }
    body.stroke = theme.border;
    body.stroke_w = 1.0;
    body.shadow = color(0, 0, 0, 120);
    body.shadow_blur = 26.0;
    body.shadow_y = 10.0;
    body.noise = 0.012;
    paint_rect(x, y, w, h, body);
    float64 inner = radius > 1.0 ? radius - 1.0 : 0.0;
    Style bar = style_solid(glassy ? color(theme.title_bg.r, theme.title_bg.g, theme.title_bg.b, 110) : theme.title_bg, 0.0);
    bar.r_tl = inner;
    bar.r_tr = inner;
    if (h <= title_h + 1.0) { bar.r_bl = inner; bar.r_br = inner; }
    paint_rect(x + 1.0, y + 1.0, w - 2.0, title_h - 1.0, bar);
}
void begin_frame() {
    if (!themed) {
        if (!theme_chosen) theme_dark();
        themed = true;
    }
    if (font == 0) font = render::get_font18();
    paint_setup();
    paint_frame += 1;
    icon_budget = 16;
    seq_count = 0;
    ed_escaped = false;
    tree_marks.clear();
    now = now_us();
    real_dt = last_frame == 0 ? 0.016 : clampf(static_cast<float64>(now - last_frame) / 1000000.0, 0.0, 0.1);
    last_frame = now;
    live_us += static_cast<uint64>(real_dt * 1000000.0);
    spring_sweep();
    dt = real_dt * clampf(time_scale, 0.05, 4.0);
    if (paused) {
        dt = step_pending ? 1.0 / 60.0 : 0.0;
        step_pending = false;
    }
    clock_s += dt;
    mouse = get_mouse_pos();
    mouse_down = key_down(vk::lbutton);
    mouse_pressed = mouse_down && !mouse_was_down;
    mouse_released = !mouse_down && mouse_was_down;
    mouse_was_down = mouse_down;
    mouse_dx = mouse.x - last_mouse_x;
    last_mouse_x = mouse.x;
    mouse_double = mouse_pressed && now - last_press < 350000;
    if (mouse_pressed) last_press = mouse_double ? 0 : now;
    right_down = key_down(0x02);
    right_pressed = right_down && !right_was_down;
    right_was_down = right_down;
    disabled = false;
    same_pending = false;
    row_pending = false;
    scroll_delta = get_scroll_delta();
    if (!mouse_down && !mouse_released) active_id = 0;
    bool want_keys = focus_id != 0 || listen_id != 0;
    if (want_keys) {
        for (int64 k = 0; k < 256; k += 1) {
            bool down = key_down(k);
            key_edge[k] = keys_polling && down && !key_prev[k];
            key_prev[k] = down;
        }
    }
    keys_polling = want_keys;
    input_blocked = popup_open && (in_rect(popup_x, popup_y, popup_draw_w, popup_h) || (sub_shown && in_rect(sub_x, sub_y, sub_w, sub_h)));
    if (modal_id != 0) input_blocked = true;
    popup_opened_now = false;
    in_window = false;
}
bool begin_window(const std::string& title, float64 x, float64 y, float64 w, float64 h) {
    win_id = hash(title, 0);
    win_drawn = false;
    if (font == 0) return false;
    if (use_host) {
        vec2 pos = host_frame.get_pos(), size = host_frame.get_size();
        win_x = pos.x; win_y = pos.y; win_w = size.x; win_h = size.y;
    } else {
        win_x = sget(win_id ^ SALT_X, x);
        win_y = sget(win_id ^ SALT_Y, y);
        win_w = w;
        win_h = h;
    }
    float64 th = theme.title_height;
    if (!input_blocked && in_rect(win_x, win_y, win_w, th) && mouse_pressed && active_id == 0) {
        active_id = win_id;
        drag_off_x = mouse.x - win_x;
        drag_off_y = mouse.y - win_y;
    }
    if (active_id == win_id && mouse_down) {
        vec2 view = render::get_view_size();
        win_x = clampf(mouse.x - drag_off_x, 0.0, view.x - win_w > 0.0 ? view.x - win_w : 0.0);
        win_y = clampf(mouse.y - drag_off_y, 0.0, view.y - th > 0.0 ? view.y - th : 0.0);
        if (use_host) host_frame.set_pos(vec2(win_x, win_y));
        else {
            sset(win_id ^ SALT_X, win_x);
            sset(win_id ^ SALT_Y, win_y);
        }
    }
    frame_surface(win_x, win_y, win_w, win_h, th, theme.window_rounding);
    text_in_row(visible(title), win_x + theme.padding, win_y, th, theme.text);
    clip_top = win_y + th;
    clip_bottom = win_y + win_h - 1.0;
    render::clip_push(vec2(win_x, clip_top), vec2(win_w, clip_bottom - clip_top));
    paint_cut = true; paint_cut_top = clip_top; paint_cut_bottom = clip_bottom;
    cur_x = win_x + theme.padding;
    cur_w = win_w - theme.padding * 2.0 - 6.0;
    content_top = clip_top + theme.padding - sget(win_id ^ SALT_SCROLL, 0.0);
    cur_y = content_top;
    in_window = true;
    win_drawn = true;
    return true;
}
void end_window() {
    if (!win_drawn) return;
    render::clip_pop();
    paint_cut = false;
    float64 view_h = clip_bottom - clip_top;
    float64 content_h = cur_y - content_top + theme.padding;
    float64 max_scroll = content_h > view_h ? content_h - view_h : 0.0;
    float64 scroll = sget(win_id ^ SALT_SCROLL, 0.0);
    if (!input_blocked && scroll_delta != 0.0 && in_rect(win_x, clip_top, win_w, view_h)) scroll -= scroll_delta * 40.0;
    scroll = clampf(scroll, 0.0, max_scroll);
    sset(win_id ^ SALT_SCROLL, scroll);
    if (max_scroll > 0.0) {
        float64 bar_h = view_h * view_h / content_h;
        if (bar_h < 24.0) bar_h = 24.0;
        float64 bar_y = clip_top + (view_h - bar_h) * (scroll / max_scroll);
        fill(win_x + win_w - 6.0, bar_y + 2.0, 3.0, bar_h - 4.0, theme.border, 1.5);
    }
    in_window = false;
    win_drawn = false;
}
void overlay_start();
void overlay_stop();
bool host_create(const std::string& title, float64 w, float64 h, int64 draw_callback) {
    overlay_start();
    vec2 view = render::get_view_size();
    vec2 pos = vec2(view.x > w ? (view.x - w) * 0.5 : 40.0, view.y > h ? (view.y - h) * 0.5 : 40.0);
    host_layer = create_layer(title, false, false);
    host_frame = create_frame(title, pos, vec2(w, h), host_layer);
    host_widget = create_widget(host_frame, title, draw_callback, true);
    host_widget.set_pos(vec2(0, 0));
    host_widget.set_size(vec2(w, h));
    host_widget.set_active(true);
    host_registered = host_layer.register_in_taskbar(title.c_str());
    host_layer.set_visible(false);
    return host_registered;
}
void host_destroy() {
    if (host_registered) host_layer.unregister_from_taskbar();
    host_registered = false;
    overlay_stop();
    shutdown();
}
bool host_visible() { return host_registered && host_frame.is_visible(); }
bool begin_host_window(const std::string& title) {
    if (!host_visible()) {
        win_drawn = false;
        active_id = 0; focus_id = 0; listen_id = 0; popup_open = false;
        return false;
    }
    use_host = true;
    bool open = begin_window(title, 0, 0, 0, 0);
    use_host = false;
    return open;
}
void next_row(float64 h, float64& x, float64& y, float64& w) {
    x = cur_x;
    y = cur_y;
    w = cur_w;
    cur_y += h + theme.gap;
}
uint64 id_scope = 0;
uint64 widget_id(const std::string& label) {
    for (uint64 i = 0; i + 2 < label.size(); i += 1)
        if (label[i] == '#' && label[i + 1] == '#' && label[i + 2] == '#') return hash(label.substr(i), win_id ^ id_scope);
    return hash(label, win_id ^ id_scope);
}
bool take_row(float64 h, float64& x, float64& y, float64& w) {
    if (row_pending) {
        row_pending = false;
        x = row_slot_x;
        w = row_slot_w;
        y = row_slot_cy - h * 0.5;
        return true;
    }
    next_row(h, x, y, w);
    return false;
}
void spacing(float64 h) { cur_y += h; }
void separator() {
    float64 x, y, w;
    next_row(1.0, x, y, w);
    fill(x, y, w, 1.0, theme.border, 0.0);
}
void label(const std::string& s) {
    float64 x, y, w;
    next_row(text_size(s).y, x, y, w);
    text(s, x, y, theme.text);
}
void label_muted(const std::string& s) {
    float64 x, y, w;
    next_row(text_size(s).y, x, y, w);
    text(s, x, y, theme.text_muted);
}
bool toggle(const std::string& label_text, bool& value) {
    uint64 id = widget_id(label_text);
    if (!row_pending && visible(label_text).size() != 0) row(label_text, "");
    float64 x, y, w, h, tx, ty, hx, hy, hw, hh;
    if (take_control(38.0, x, y, w, h)) {
        hx = row_hx; hy = row_hy; hw = row_hw; hh = row_hh;
        tx = x + w - 38.0 - 4.0;
        ty = y + h * 0.5 - 11.0;
    } else {
        hw = cur_w - 12.0;
        hh = 36.0;
        place(hw, hh, hx, hy);
        tx = hx + hw - 38.0;
        ty = hy + 7.0;
    }
    bool hot, held;
    bool changed = click_behavior(id, hx, hy, hw, hh, hot, held);
    if (changed) value = !value;
    float64 on = spring_smooth(id, value ? 1.0 : 0.0), k = clampf(on, 0.0, 1.0);
    float64 hover = spring_snappy(id ^ SALT_IND, hot ? 1.0 : 0.0), press = spring_snappy(kid(id, 2), held ? 1.0 : 0.0);
    fill(tx, ty, 38.0, 22.0, mix(ink_a(0.10 + 0.05 * hover), with_alpha(theme.accent, 1.0), k), 11.0);
    if (k < 0.98) outline(tx, ty, 38.0, 22.0, ink_a(0.14 * (1.0 - k)), 11.0);
    float64 kw = 16.0 + 4.0 * press, x0 = tx + 3.0, x1 = tx + 38.0 - 3.0 - kw, kx = x0 + (x1 - x0) * on;
    float64 lum = (0.2126 * static_cast<float64>(theme.accent.r) + 0.7152 * static_cast<float64>(theme.accent.g) + 0.0722 * static_cast<float64>(theme.accent.b)) / 255.0;
    color white = color(255, 255, 255, 255);
    color knob = lum > 0.6 ? mix(white, theme.accent_text, k) : white;
    Style st = style_solid(mix(with_alpha(theme.text, 1.0), knob, k), 8.0);
    st.shadow = color(0, 0, 0, 64);
    st.shadow_blur = 3.0;
    st.shadow_y = 1.0;
    paint_rect(kx, ty + 3.0, kw, 16.0, st);
    return changed;
}
bool tabs(const std::string& name, const std::vector<std::string>& labels, int64& index) {
    float64 x, y, w, h = theme.row_height + 4.0;
    bool rowed = take_row(h, x, y, w);
    if (labels.size() == 0) return false;
    fill(x, y, w, h, theme.widget_bg, theme.rounding);
    float64 cell = w / static_cast<float64>(labels.size());
    bool changed = false;
    for (uint64 i = 0; i < labels.size(); i += 1) {
        uint64 id = hash(name, win_id) ^ ((i + 1) * 0x9e3779b97f4a7c15ULL);
        float64 cx = x + cell * static_cast<float64>(i);
        bool hot, held;
        if (click_behavior(id, cx, y, cell, h, hot, held) && index != static_cast<int64>(i)) {
            index = static_cast<int64>(i);
            changed = true;
        }
        bool selected = index == static_cast<int64>(i);
        float64 on = anim(id, selected ? 1.0 : (hot ? 0.25 : 0.0), 16.0);
        if (on > 0.02) fill(cx + 3.0, y + 3.0, cell - 6.0, h - 6.0, mix(theme.widget_bg, theme.accent, on), theme.rounding - 2.0);
        text_in_row(labels[i], cx + (cell - text_size(labels[i]).x) * 0.5, y, h, mix(theme.text_muted, theme.accent_text, selected ? on : 0.0));
    }
    return changed;
}
bool header(const std::string& label_text, bool open_by_default) {
    uint64 id = widget_id(label_text);
    float64 x = cur_x, y = cur_y, w = cur_w, h = 42.0;
    cur_y += h + 6.0;
    row_pending = false;
    row_index = 0;
    bool open = sget(id ^ SALT_OPEN, open_by_default ? 1.0 : 0.0) > 0.5;
    bool hot, held;
    if (click_behavior(id, x, y, w, h, hot, held)) {
        open = !open;
        sset(id ^ SALT_OPEN, open ? 1.0 : 0.0);
    }
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), turn = clampf(spring_smooth(id ^ SALT_IND, open ? 1.0 : 0.0), 0.0, 1.0);
    float64 press = spring_snappy(id ^ SALT_SHOWN, held ? 1.0 : 0.0), in = w * 0.005 * press;
    fill(x + in, y, w - in * 2.0, h, with_alpha(theme.text, 0.03 + 0.035 * hover + 0.015 * turn), theme.rounding);
    outline(x + in, y, w - in * 2.0, h, with_alpha(theme.text, 0.06 + 0.04 * turn), theme.rounding);
    color c = mix(with_alpha(theme.text, 0.55 + 0.3 * hover), theme.accent, turn);
    float64 cx = x + 21.0, cy = y + h * 0.5;
    if (turn < 0.98) icon("chevron-right", cx, cy, 18.0, with_alpha(c, static_cast<float64>(c.a) / 255.0 * (1.0 - turn)));
    if (turn > 0.02) icon("chevron-down", cx, cy, 18.0, with_alpha(c, static_cast<float64>(c.a) / 255.0 * turn));
    text_in_row(visible(label_text), x + 40.0, y, h, with_alpha(theme.text, 0.92));
    return open;
}
bool keybind(const std::string& label_text, int64& key) {
    uint64 id = widget_id(label_text);
    float64 x, y, w, h = theme.row_height;
    bool rowed = take_row(h, x, y, w);
    float64 bw = 96.0, bx = x + w - bw;
    bool hot, held, changed = false;
    bool listening = listen_id == id;
    if (click_behavior(id, bx, y, bw, h, hot, held) && !listening) listen_id = id;
    else if (listening && keys_polling) {
        if (key_hit(0x1b)) { key = 0; listen_id = 0; changed = true; }
        else {
            for (int64 k = 2; k < 256; k += 1) {
                if (!key_hit(k)) continue;
                key = k;
                listen_id = 0;
                changed = true;
                break;
            }
        }
    }
    listening = listen_id == id;
    if (!rowed) text_in_row(visible(label_text), x, y, h, theme.text);
    fill(bx, y, bw, h, hot || listening ? theme.widget_hover : theme.widget_bg, theme.rounding);
    outline(bx, y, bw, h, listening ? theme.accent : theme.border, theme.rounding);
    std::string shown = listening ? "..." : key_name(key);
    text_in_row(shown, bx + (bw - text_size(shown).x) * 0.5, y, h, listening ? theme.accent : theme.text);
    return changed;
}
float64 group_x = 0, group_w = 0, group_top = 0;
uint64 group_key = 0;
void begin_group(const std::string& title) {
    group_key = widget_id(title) ^ SALT_GROUP;
    float64 h = sget(group_key ^ SALT_CONTENT, 0.0);
    group_x = cur_x;
    group_w = cur_w;
    group_top = cur_y;
    if (h > 0.0) {
        fill(cur_x, cur_y, cur_w, h, mix(theme.window_bg, theme.widget_bg, 0.45), theme.rounding);
        outline(cur_x, cur_y, cur_w, h, theme.border, theme.rounding);
    }
    float64 head = theme.row_height + 6.0;
    fill(cur_x + 12.0, cur_y + (head - 14.0) * 0.5, 3.0, 14.0, theme.accent, 1.5);
    text_in_row(visible(title), cur_x + 22.0, cur_y, head, theme.text);
    cur_y += head + 2.0;
    cur_x += 12.0;
    cur_w -= 24.0;
}
void end_group() {
    cur_y += 12.0 - theme.gap;
    sset(group_key ^ SALT_CONTENT, cur_y - group_top);
    cur_x = group_x;
    cur_w = group_w;
    cur_y += theme.gap;
}
bool col_active = false;
float64 col_x = 0, col_w = 0, col_top = 0, col_bottom = 0;
void column(float64 from, float64 to) {
    if (!col_active) {
        col_active = true;
        col_x = cur_x;
        col_w = cur_w;
        col_top = cur_y;
        col_bottom = cur_y;
    }
    if (cur_y > col_bottom) col_bottom = cur_y;
    float64 half_gap = theme.gap * 0.5;
    cur_x = col_x + col_w * from + (from > 0.0 ? half_gap : 0.0);
    cur_w = col_w * (to - from) - (from > 0.0 ? half_gap : 0.0) - (to < 1.0 ? half_gap : 0.0);
    cur_y = col_top;
}
void end_columns() {
    if (!col_active) return;
    if (cur_y > col_bottom) col_bottom = cur_y;
    cur_x = col_x;
    cur_w = col_w;
    cur_y = col_bottom;
    col_active = false;
}
void placeholder(const std::string& caption, float64 height) {
    float64 x, y, w;
    next_row(height, x, y, w);
    fill(x, y, w, height, mix(theme.window_bg, theme.widget_bg, 0.45), theme.rounding);
    outline(x, y, w, height, theme.border, theme.rounding);
    vec2 size = text_size(caption);
    text(caption, x + (w - size.x) * 0.5, y + (height - size.y) * 0.5, theme.text_muted);
}
bool segmented(const std::string& label_text, const std::vector<std::string>& items, int64& index) {
    uint64 base = widget_id(label_text);
    float64 x, y, w, h = theme.row_height;
    bool rowed = take_row(h, x, y, w);
    if (!rowed) text_in_row(visible(label_text), x, y, h, theme.text);
    if (items.size() == 0) return false;
    float64 bw = rowed ? w : w * 0.5, bx = x + w - bw, cell = bw / static_cast<float64>(items.size());
    fill(bx, y, bw, h, theme.widget_bg, theme.rounding);
    outline(bx, y, bw, h, theme.border, theme.rounding);
    bool changed = false;
    for (uint64 i = 0; i < items.size(); i += 1) {
        bool hot, held;
        if (click_behavior(base ^ ((i + 1) * GOLDEN), bx + cell * static_cast<float64>(i), y, cell, h, hot, held) && index != static_cast<int64>(i)) {
            index = static_cast<int64>(i);
            changed = true;
        }
    }
    float64 thumb = spring_smooth(base ^ SALT_IND, cell * static_cast<float64>(index));
    fill(bx + thumb + 2.0, y + 2.0, cell - 4.0, h - 4.0, theme.widget_hover, theme.rounding - 2.0);
    for (uint64 i = 0; i < items.size(); i += 1) {
        float64 cx = bx + cell * static_cast<float64>(i);
        bool selected = index == static_cast<int64>(i);
        text_in_row(items[i], cx + (cell - text_size(items[i]).x) * 0.5, y, h, selected ? theme.text : theme.text_muted);
    }
    return changed;
}
color with_alpha(color c, float64 a) { return color(c.r, c.g, c.b, static_cast<uint8>(255.0 * clampf(a, 0.0, 1.0))); }
void text_px(const std::string& s, float64 x, float64 y, color c, float64 px) {
    render::draw_text(s, vec2(floor(x + 0.5), floor(y + 0.5)), faded(c), font, 0, color(0, 0, 0, 0), 0.0, px);
}
std::string upper(const std::string& s);
float64 spaced_text(const std::string& s, float64 x, float64 y, color c, float64 px, float64 spacing);
void group(const std::string& caption_text) {
    std::string caption = upper(caption_text);
    float64 x = cur_x, y = cur_y, w = cur_w, h = 38.0;
    cur_y += h + 6.0;
    row_pending = false;
    row_index = 0;
    float64 px = 12.5;
    vec2 size = render::get_text_size(font, caption, px);
    float64 cy = floor(y + h - 11.0);
    float64 end = spaced_text(caption, x + 12.0, cy - size.y * 0.5, with_alpha(theme.text, 0.50), px, 0.9);
    float64 lx = x + 12.0 + end + 12.0;
    if (lx < x + w) fill(lx, cy, x + w - lx, 1.0, with_alpha(theme.text, 0.07), 0.0);
}
std::vector<std::string> wrap(const std::string& s, float64 max_w, float64 px) {
    std::vector<std::string> lines;
    std::string current = "", word = "";
    for (uint64 i = 0; i <= s.size(); i += 1) {
        bool at_end = i == s.size();
        if (!at_end && s[i] != ' ') { word += s.substr(i, 1); continue; }
        if (word.size() == 0) continue;
        std::string trial = current.size() == 0 ? word : current + " " + word;
        if (current.size() != 0 && render::get_text_size(font, trial, px).x > max_w) {
            lines.push_back(current);
            current = word;
        } else current = trial;
        word = "";
    }
    if (current.size() != 0) lines.push_back(current);
    return lines;
}
void row(const std::string& title, const std::string& desc) {
    bool has_desc = desc.size() != 0;
    float64 x = cur_x, y = cur_y, w = cur_w;
    float64 small = theme.font_px - 2.0, title_h = text_size("Ag").y;
    float64 text_max = w * 0.58 - 36.0;
    if (text_max < 80.0) text_max = 80.0;
    std::vector<std::string> lines;
    float64 line_h = 0.0;
    if (has_desc) {
        lines = wrap(desc, text_max, small);
        line_h = render::get_text_size(font, "Ag", small).y + 2.0;
    }
    float64 h = 42.0;
    if (has_desc) {
        float64 need = 12.0 + title_h + 3.0 + line_h * static_cast<float64>(lines.size()) + 12.0;
        if (need > h) h = need;
    }
    cur_y += h + 6.0;
    uint64 id = hash(title, win_id ^ (static_cast<uint64>(row_index + 1) * GOLDEN));
    bool over = active_id == 0 && hovered(x, y, w, h);
    float64 hover = spring_snappy(id, over ? 1.0 : 0.0);
    if (hover > 0.004) fill(x, y, w, h, with_alpha(theme.text, 0.03 * hover), theme.rounding);
    if (row_index > 0) fill(x + 12.0, y - 3.0, w - 24.0, 1.0, with_alpha(theme.text, 0.06), 0.0);
    if (has_desc) {
        text(visible(title), x + 12.0, y + 12.0, theme.text);
        for (uint64 i = 0; i < lines.size(); i += 1)
            text_px(lines[i], x + 12.0, y + 12.0 + title_h + 3.0 + line_h * static_cast<float64>(i), theme.text_muted, small);
    } else text_in_row(visible(title), x + 12.0, y, h, theme.text);
    row_index += 1;
    row_pending = true;
    row_slot_w = w * 0.42;
    row_slot_x = x + w - 6.0 - row_slot_w;
    row_slot_cy = y + h * 0.5;
    row_hx = x; row_hy = y; row_hw = w; row_hh = h;
}
const int64 ICON_COUNT = 111;
const std::string ICON_NAMES[111] = {
    "settings", "sliders-horizontal", "user", "users", "house", "search", "bell", "eye",
    "eye-off", "keyboard", "mouse", "palette", "layout-dashboard", "layout-grid", "monitor", "sun",
    "moon", "check", "x", "plus", "minus", "chevron-down", "chevron-up", "chevron-left",
    "chevron-right", "info", "circle-alert", "triangle-alert", "star", "heart", "lock", "lock-open",
    "folder", "file", "save", "trash", "download", "upload", "refresh-cw", "play",
    "pause", "volume-2", "wifi", "globe", "clock", "calendar", "type", "image",
    "code", "terminal", "copy", "pencil", "link", "zap", "shield", "cpu",
    "database", "list", "menu", "funnel", "wrench", "package", "layers", "box",
    "square", "circle", "maximize-2", "minimize-2", "power", "bookmark", "tag", "mail",
    "message-square", "move-horizontal", "pipette", "table", "chart-line", "droplets", "orbit", "activity",
    "shapes", "rows-3", "toggle-right", "square-check", "list-checks", "sliders-vertical", "columns-3", "hash",
    "file-text", "chevrons-up-down", "mouse-pointer-click", "panel-top", "list-tree", "text-cursor-input", "circle-check", "circle-x",
    "party-popper", "sparkles", "arrow-left", "arrow-right", "arrow-up", "arrow-down", "ellipsis", "rocket",
    "step-forward", "rewind", "bell-ring", "radar", "folder-open", "arrow-up-down", "gauge"
};
const int64 ICON_START[111] = {
    0, 409, 455, 638, 901, 998, 1201, 1406, 1707, 1948, 2058, 2269, 2615, 2796, 2977, 3057,
    3215, 3447, 3455, 3466, 3477, 3483, 3491, 3499, 3507, 3515, 3723, 3931, 4011, 4145, 4357, 4506,
    4649, 4741, 4828, 4940, 5030, 5080, 5130, 5315, 5385, 5476, 5638, 5785, 6087, 6292, 6377, 6413,
    6565, 6580, 6593, 6712, 6793, 7024, 7136, 7330, 7505, 7873, 7904, 7920, 7994, 8188, 8281, 8387,
    8475, 8545, 8743, 8768, 8793, 8946, 9022, 9131, 9218, 9294, 9314, 9470, 9555, 9586, 9871, 10285,
    10347, 10547, 10627, 10926, 11003, 11033, 11079, 11159, 11180, 11282, 11297, 11371, 11446, 11502, 11652, 11857,
    12065, 12311, 12498, 12511, 12524, 12537, 12550, 12662, 12975, 13050, 13177, 13444, 13833, 13955, 13980
};
const float64 ICON_DATA[14133] = {
    2.0, 157.0, 9.67, 4.14, 9.75, 3.7, 9.91, 3.3, 10.14, 2.94, 10.43, 2.63, 10.76, 2.37, 11.14, 2.18, 11.56, 2.06, 12.0, 2.02,
    12.44, 2.06, 12.86, 2.18, 13.24, 2.37, 13.57, 2.63, 13.86, 2.94, 14.09, 3.3, 14.25, 3.7, 14.33, 4.14, 14.41, 4.58, 14.58, 4.99,
    14.82, 5.37, 15.12, 5.69, 15.49, 5.96, 15.9, 6.14, 16.34, 6.25, 16.78, 6.27, 17.22, 6.2, 17.65, 6.05, 18.07, 5.91, 18.49, 5.84,
    18.92, 5.86, 19.33, 5.95, 19.72, 6.12, 20.07, 6.35, 20.38, 6.65, 20.64, 7.01, 20.83, 7.41, 20.93, 7.83, 20.96, 8.26, 20.9, 8.68,
    20.78, 9.08, 20.58, 9.46, 20.31, 9.79, 19.98, 10.09, 19.64, 10.38, 19.36, 10.73, 19.16, 11.12, 19.03, 11.55, 18.98, 12.0, 19.03, 12.45,
    19.15, 12.88, 19.36, 13.27, 19.64, 13.62, 19.98, 13.91, 20.31, 14.21, 20.58, 14.54, 20.78, 14.92, 20.9, 15.32, 20.96, 15.74, 20.93, 16.17,
    20.83, 16.59, 20.64, 16.99, 20.38, 17.35, 20.07, 17.65, 19.72, 17.88, 19.33, 18.05, 18.92, 18.14, 18.49, 18.16, 18.07, 18.09, 17.65, 17.95,
    17.22, 17.8, 16.78, 17.73, 16.34, 17.75, 15.9, 17.86, 15.49, 18.04, 15.12, 18.3, 14.82, 18.63, 14.58, 19.0, 14.41, 19.42, 14.33, 19.86,
    14.25, 20.3, 14.09, 20.7, 13.86, 21.06, 13.57, 21.37, 13.24, 21.63, 12.86, 21.82, 12.44, 21.94, 12.0, 21.98, 11.56, 21.94, 11.14, 21.82,
    10.76, 21.63, 10.43, 21.37, 10.14, 21.06, 9.91, 20.7, 9.75, 20.3, 9.67, 19.86, 9.59, 19.42, 9.42, 19.0, 9.19, 18.63, 8.88, 18.3,
    8.51, 18.04, 8.1, 17.86, 7.66, 17.75, 7.22, 17.73, 6.78, 17.8, 6.35, 17.95, 5.93, 18.09, 5.51, 18.16, 5.08, 18.14, 4.67, 18.05,
    4.28, 17.88, 3.93, 17.65, 3.62, 17.35, 3.36, 16.99, 3.17, 16.59, 3.07, 16.17, 3.04, 15.74, 3.1, 15.32, 3.22, 14.92, 3.42, 14.54,
    3.69, 14.21, 4.02, 13.91, 4.36, 13.62, 4.64, 13.27, 4.85, 12.88, 4.97, 12.45, 5.02, 12.0, 4.97, 11.55, 4.85, 11.12, 4.64, 10.73,
    4.36, 10.38, 4.02, 10.09, 3.69, 9.79, 3.42, 9.46, 3.22, 9.08, 3.1, 8.68, 3.05, 8.26, 3.07, 7.83, 3.17, 7.41, 3.36, 7.01,
    3.62, 6.65, 3.93, 6.35, 4.28, 6.12, 4.67, 5.96, 5.08, 5.86, 5.51, 5.85, 5.93, 5.91, 6.35, 6.05, 6.78, 6.2, 7.22, 6.27,
    7.66, 6.25, 8.1, 6.14, 8.51, 5.96, 8.88, 5.69, 9.18, 5.37, 9.42, 4.99, 9.59, 4.58, 9.67, 4.14, 46.0, 15.0, 12.0, 14.97,
    12.44, 14.87, 12.87, 14.72, 13.26, 14.52, 13.63, 14.26, 13.97, 13.97, 14.26, 13.63, 14.52, 13.26, 14.72, 12.87, 14.87, 12.44, 14.97, 12.0,
    15.0, 11.56, 14.97, 11.13, 14.87, 10.74, 14.72, 10.37, 14.52, 10.03, 14.26, 9.74, 13.97, 9.48, 13.63, 9.28, 13.26, 9.13, 12.87, 9.03,
    12.44, 9.0, 12.0, 9.03, 11.56, 9.13, 11.13, 9.28, 10.74, 9.48, 10.37, 9.74, 10.03, 10.03, 9.74, 10.37, 9.48, 10.74, 9.28, 11.13,
    9.13, 11.56, 9.03, 12.0, 9.0, 12.44, 9.03, 12.87, 9.13, 13.26, 9.28, 13.63, 9.48, 13.97, 9.74, 14.26, 10.03, 14.52, 10.37, 14.72,
    10.74, 14.87, 11.13, 14.97, 11.56, 15.0, 12.0, 15.0, 12.0, 9.0, 2.0, 10.0, 5.0, 3.0, 5.0, 2.0, 12.0, 19.0, 3.0, 19.0,
    2.0, 14.0, 3.0, 14.0, 7.0, 2.0, 16.0, 17.0, 16.0, 21.0, 2.0, 21.0, 12.0, 12.0, 12.0, 2.0, 21.0, 19.0, 16.0, 19.0,
    2.0, 21.0, 5.0, 14.0, 5.0, 2.0, 8.0, 10.0, 8.0, 14.0, 2.0, 8.0, 12.0, 3.0, 12.0, 2.0, 32.0, 19.0, 21.0, 19.0,
    19.0, 18.97, 18.53, 18.89, 18.08, 18.77, 17.65, 18.59, 17.24, 18.38, 16.85, 18.12, 16.5, 17.83, 16.17, 17.5, 15.88, 17.15, 15.62, 16.76,
    15.41, 16.35, 15.23, 15.92, 15.11, 15.47, 15.03, 15.0, 15.0, 9.0, 15.0, 8.53, 15.03, 8.08, 15.11, 7.65, 15.23, 7.24, 15.41, 6.85,
    15.62, 6.5, 15.88, 6.17, 16.17, 5.88, 16.5, 5.62, 16.85, 5.41, 17.24, 5.23, 17.65, 5.11, 18.08, 5.03, 18.53, 5.0, 19.0, 5.0,
    21.0, 58.0, 16.0, 7.0, 15.97, 7.47, 15.89, 7.92, 15.77, 8.35, 15.59, 8.76, 15.38, 9.15, 15.12, 9.5, 14.83, 9.83, 14.5, 10.12,
    14.15, 10.38, 13.76, 10.59, 13.35, 10.77, 12.92, 10.89, 12.47, 10.97, 12.0, 11.0, 11.53, 10.97, 11.08, 10.89, 10.65, 10.77, 10.24, 10.59,
    9.85, 10.38, 9.5, 10.12, 9.17, 9.83, 8.88, 9.5, 8.62, 9.15, 8.41, 8.76, 8.23, 8.35, 8.11, 7.92, 8.03, 7.47, 8.0, 7.0,
    8.03, 6.53, 8.11, 6.08, 8.23, 5.65, 8.41, 5.24, 8.62, 4.85, 8.88, 4.5, 9.17, 4.17, 9.5, 3.88, 9.85, 3.62, 10.24, 3.41,
    10.65, 3.23, 11.08, 3.11, 11.53, 3.03, 12.0, 3.0, 12.47, 3.03, 12.92, 3.11, 13.35, 3.23, 13.76, 3.41, 14.15, 3.62, 14.5, 3.88,
    14.83, 4.17, 15.12, 4.5, 15.38, 4.85, 15.59, 5.24, 15.77, 5.65, 15.89, 6.08, 15.97, 6.53, 16.0, 7.0, 16.0, 7.0, 4.0, 32.0,
    16.0, 21.0, 16.0, 19.0, 15.97, 18.53, 15.89, 18.08, 15.77, 17.65, 15.59, 17.24, 15.38, 16.85, 15.12, 16.5, 14.83, 16.17, 14.5, 15.88,
    14.15, 15.62, 13.76, 15.41, 13.35, 15.23, 12.92, 15.11, 12.47, 15.03, 12.0, 15.0, 6.0, 15.0, 5.53, 15.03, 5.08, 15.11, 4.65, 15.23,
    4.24, 15.41, 3.85, 15.62, 3.5, 15.88, 3.17, 16.17, 2.88, 16.5, 2.62, 16.85, 2.41, 17.24, 2.23, 17.65, 2.11, 18.08, 2.03, 18.53,
    2.0, 19.0, 2.0, 21.0, 25.0, 16.0, 3.13, 16.43, 3.27, 16.83, 3.45, 17.21, 3.67, 17.56, 3.93, 17.88, 4.23, 18.16, 4.55, 18.41,
    4.91, 18.61, 5.29, 18.78, 5.69, 18.9, 6.11, 18.97, 6.55, 19.0, 7.0, 18.97, 7.45, 18.9, 7.89, 18.78, 8.31, 18.61, 8.71, 18.41,
    9.09, 18.16, 9.45, 17.88, 9.77, 17.56, 10.07, 17.21, 10.33, 16.83, 10.55, 16.43, 10.73, 16.0, 10.87, 14.0, 22.0, 21.0, 22.0, 19.0,
    21.97, 18.55, 21.9, 18.11, 21.78, 17.69, 21.61, 17.29, 21.41, 16.91, 21.16, 16.55, 20.88, 16.23, 20.56, 15.93, 20.21, 15.67, 19.84, 15.45,
    19.43, 15.27, 19.0, 15.13, 58.0, 13.0, 7.0, 12.97, 7.47, 12.89, 7.92, 12.77, 8.35, 12.59, 8.76, 12.38, 9.15, 12.12, 9.5, 11.83,
    9.83, 11.5, 10.12, 11.15, 10.38, 10.76, 10.59, 10.35, 10.77, 9.92, 10.89, 9.47, 10.97, 9.0, 11.0, 8.53, 10.97, 8.08, 10.89, 7.65,
    10.77, 7.24, 10.59, 6.85, 10.38, 6.5, 10.12, 6.17, 9.83, 5.88, 9.5, 5.62, 9.15, 5.41, 8.76, 5.23, 8.35, 5.11, 7.92, 5.03,
    7.47, 5.0, 7.0, 5.03, 6.53, 5.11, 6.08, 5.23, 5.65, 5.41, 5.24, 5.62, 4.85, 5.88, 4.5, 6.17, 4.17, 6.5, 3.88, 6.85,
    3.62, 7.24, 3.41, 7.65, 3.23, 8.08, 3.11, 8.53, 3.03, 9.0, 3.0, 9.47, 3.03, 9.92, 3.11, 10.35, 3.23, 10.76, 3.41, 11.15,
    3.62, 11.5, 3.88, 11.83, 4.17, 12.12, 4.5, 12.38, 4.85, 12.59, 5.24, 12.77, 5.65, 12.89, 6.08, 12.97, 6.53, 13.0, 7.0, 13.0,
    7.0, 2.0, 12.0, 15.0, 21.0, 15.0, 13.0, 14.92, 12.61, 14.71, 12.29, 14.39, 12.08, 14.0, 12.0, 10.0, 12.0, 9.61, 12.08, 9.29,
    12.29, 9.08, 12.61, 9.0, 13.0, 9.0, 21.0, 35.0, 3.0, 10.0, 3.05, 9.57, 3.19, 9.16, 3.41, 8.79, 3.71, 8.47, 10.71, 2.47,
    11.05, 2.24, 11.42, 2.09, 11.8, 2.01, 12.2, 2.01, 12.58, 2.09, 12.95, 2.24, 13.29, 2.47, 20.29, 8.47, 20.59, 8.79, 20.81, 9.16,
    20.95, 9.57, 21.0, 10.0, 21.0, 19.0, 20.95, 19.46, 20.8, 19.88, 20.56, 20.25, 20.25, 20.56, 19.88, 20.8, 19.46, 20.95, 19.0, 21.0,
    5.0, 21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44, 20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.0, 10.0, 2.0, 2.0,
    21.0, 21.0, 16.66, 16.66, 98.0, 19.0, 11.0, 18.98, 11.55, 18.93, 12.09, 18.84, 12.61, 18.71, 13.13, 18.56, 13.63, 18.37, 14.11, 18.15,
    14.58, 17.91, 15.04, 17.63, 15.47, 17.33, 15.89, 17.01, 16.28, 16.66, 16.66, 16.28, 17.01, 15.89, 17.33, 15.47, 17.63, 15.04, 17.91, 14.58,
    18.15, 14.11, 18.37, 13.63, 18.56, 13.13, 18.71, 12.61, 18.84, 12.09, 18.93, 11.55, 18.98, 11.0, 19.0, 10.45, 18.98, 9.91, 18.93, 9.39,
    18.84, 8.87, 18.71, 8.37, 18.56, 7.89, 18.37, 7.42, 18.15, 6.96, 17.91, 6.53, 17.63, 6.11, 17.33, 5.72, 17.01, 5.34, 16.66, 4.99,
    16.28, 4.67, 15.89, 4.37, 15.47, 4.09, 15.04, 3.85, 14.58, 3.63, 14.11, 3.44, 13.63, 3.29, 13.13, 3.16, 12.61, 3.07, 12.09, 3.02,
    11.55, 3.0, 11.0, 3.02, 10.45, 3.07, 9.91, 3.16, 9.39, 3.29, 8.87, 3.44, 8.37, 3.63, 7.89, 3.85, 7.42, 4.09, 6.96, 4.37,
    6.53, 4.67, 6.11, 4.99, 5.72, 5.34, 5.34, 5.72, 4.99, 6.11, 4.67, 6.53, 4.37, 6.96, 4.09, 7.42, 3.85, 7.89, 3.63, 8.37,
    3.44, 8.87, 3.29, 9.39, 3.16, 9.91, 3.07, 10.45, 3.02, 11.0, 3.0, 11.55, 3.02, 12.09, 3.07, 12.61, 3.16, 13.13, 3.29, 13.63,
    3.44, 14.11, 3.63, 14.58, 3.85, 15.04, 4.09, 15.47, 4.37, 15.89, 4.67, 16.28, 4.99, 16.66, 5.34, 17.01, 5.72, 17.33, 6.11, 17.63,
    6.53, 17.91, 6.96, 18.15, 7.42, 18.37, 7.89, 18.56, 8.37, 18.71, 8.87, 18.84, 9.39, 18.93, 9.91, 18.98, 10.45, 19.0, 11.0, 19.0,
    11.0, 2.0, 11.0, 10.27, 21.0, 10.52, 21.34, 10.83, 21.62, 11.18, 21.83, 11.58, 21.96, 12.0, 22.0, 12.42, 21.96, 12.82, 21.83, 13.17,
    21.62, 13.48, 21.34, 13.73, 21.0, 90.0, 3.26, 15.32, 3.06, 15.65, 3.0, 16.03, 3.09, 16.4, 3.31, 16.72, 3.62, 16.93, 4.0, 17.0,
    20.0, 17.0, 20.38, 16.93, 20.69, 16.72, 20.91, 16.41, 21.0, 16.03, 20.94, 15.66, 20.74, 15.33, 20.5, 15.08, 20.27, 14.84, 20.04, 14.58,
    19.81, 14.31, 19.58, 14.02, 19.37, 13.71, 19.16, 13.38, 18.96, 13.03, 18.78, 12.64, 18.61, 12.22, 18.46, 11.76, 18.33, 11.26, 18.21, 10.71,
    18.12, 10.11, 18.06, 9.47, 18.01, 8.76, 18.0, 8.0, 17.98, 7.53, 17.93, 7.07, 17.84, 6.62, 17.72, 6.19, 17.57, 5.77, 17.39, 5.36,
    17.18, 4.97, 16.94, 4.6, 16.68, 4.25, 16.39, 3.92, 16.08, 3.61, 15.75, 3.32, 15.4, 3.06, 15.03, 2.82, 14.64, 2.61, 14.23, 2.43,
    13.81, 2.28, 13.38, 2.16, 12.93, 2.07, 12.47, 2.02, 12.0, 2.0, 11.53, 2.02, 11.07, 2.07, 10.62, 2.16, 10.19, 2.28, 9.77, 2.43,
    9.36, 2.61, 8.97, 2.82, 8.6, 3.06, 8.25, 3.32, 7.92, 3.61, 7.61, 3.92, 7.32, 4.25, 7.06, 4.6, 6.82, 4.97, 6.61, 5.36,
    6.43, 5.77, 6.28, 6.19, 6.16, 6.62, 6.07, 7.07, 6.02, 7.53, 6.0, 8.0, 5.99, 8.76, 5.94, 9.47, 5.88, 10.11, 5.79, 10.71,
    5.67, 11.26, 5.54, 11.76, 5.39, 12.22, 5.22, 12.64, 5.04, 13.03, 4.84, 13.38, 4.63, 13.71, 4.42, 14.02, 4.19, 14.31, 3.96, 14.58,
    3.73, 14.83, 3.5, 15.08, 3.26, 15.32, 2.0, 103.0, 2.06, 12.35, 2.01, 12.12, 2.01, 11.88, 2.06, 11.65, 2.28, 11.16, 2.52, 10.68,
    2.79, 10.21, 3.07, 9.76, 3.38, 9.33, 3.7, 8.91, 4.05, 8.52, 4.41, 8.14, 4.79, 7.78, 5.18, 7.44, 5.59, 7.12, 6.02, 6.82,
    6.46, 6.54, 6.91, 6.28, 7.38, 6.04, 7.86, 5.83, 8.34, 5.64, 8.84, 5.47, 9.35, 5.33, 9.87, 5.21, 10.39, 5.12, 10.92, 5.05,
    11.46, 5.01, 12.0, 5.0, 12.54, 5.01, 13.08, 5.05, 13.61, 5.12, 14.13, 5.21, 14.65, 5.33, 15.16, 5.47, 15.66, 5.64, 16.14, 5.83,
    16.62, 6.04, 17.09, 6.28, 17.54, 6.54, 17.98, 6.82, 18.41, 7.12, 18.82, 7.44, 19.21, 7.78, 19.59, 8.14, 19.95, 8.52, 20.3, 8.91,
    20.62, 9.33, 20.93, 9.76, 21.21, 10.21, 21.48, 10.68, 21.72, 11.16, 21.94, 11.65, 21.99, 11.88, 21.99, 12.12, 21.94, 12.35, 21.72, 12.84,
    21.48, 13.32, 21.21, 13.79, 20.93, 14.24, 20.62, 14.67, 20.3, 15.09, 19.95, 15.48, 19.59, 15.86, 19.21, 16.22, 18.82, 16.56, 18.41, 16.88,
    17.98, 17.18, 17.54, 17.46, 17.09, 17.72, 16.62, 17.96, 16.14, 18.17, 15.66, 18.36, 15.16, 18.53, 14.65, 18.67, 14.13, 18.79, 13.61, 18.88,
    13.08, 18.95, 12.54, 18.99, 12.0, 19.0, 11.46, 18.99, 10.92, 18.95, 10.39, 18.88, 9.87, 18.79, 9.35, 18.67, 8.84, 18.53, 8.34, 18.36,
    7.86, 18.17, 7.38, 17.96, 6.91, 17.72, 6.46, 17.46, 6.02, 17.18, 5.59, 16.88, 5.18, 16.56, 4.79, 16.22, 4.41, 15.86, 4.05, 15.48,
    3.7, 15.09, 3.38, 14.67, 3.07, 14.24, 2.79, 13.79, 2.52, 13.32, 2.28, 12.84, 2.06, 12.35, 46.0, 15.0, 12.0, 14.97, 12.44, 14.87,
    12.87, 14.72, 13.26, 14.52, 13.63, 14.26, 13.97, 13.97, 14.26, 13.63, 14.52, 13.26, 14.72, 12.87, 14.87, 12.44, 14.97, 12.0, 15.0, 11.56,
    14.97, 11.13, 14.87, 10.74, 14.72, 10.37, 14.52, 10.03, 14.26, 9.74, 13.97, 9.48, 13.63, 9.28, 13.26, 9.13, 12.87, 9.03, 12.44, 9.0,
    12.0, 9.03, 11.56, 9.13, 11.13, 9.28, 10.74, 9.48, 10.37, 9.74, 10.03, 10.03, 9.74, 10.37, 9.48, 10.74, 9.28, 11.13, 9.13, 11.56,
    9.03, 12.0, 9.0, 12.44, 9.03, 12.87, 9.13, 13.26, 9.28, 13.63, 9.48, 13.97, 9.74, 14.26, 10.03, 14.52, 10.37, 14.72, 10.74, 14.87,
    11.13, 14.97, 11.56, 15.0, 12.0, 15.0, 12.0, 4.0, 34.0, 10.73, 5.07, 11.33, 5.02, 11.92, 5.0, 12.51, 5.01, 13.1, 5.05, 13.68,
    5.13, 14.25, 5.23, 14.81, 5.37, 15.36, 5.54, 15.9, 5.73, 16.43, 5.95, 16.94, 6.2, 17.44, 6.48, 17.93, 6.78, 18.4, 7.11, 18.85,
    7.46, 19.28, 7.84, 19.69, 8.24, 20.09, 8.66, 20.46, 9.11, 20.8, 9.58, 21.13, 10.07, 21.42, 10.58, 21.69, 11.1, 21.94, 11.65, 21.99,
    11.88, 21.99, 12.12, 21.94, 12.35, 21.74, 12.79, 21.53, 13.22, 21.3, 13.64, 21.05, 14.05, 20.78, 14.45, 20.49, 14.84, 23.0, 14.09, 14.16,
    13.75, 14.44, 13.38, 14.66, 12.99, 14.83, 12.59, 14.94, 12.18, 14.99, 11.77, 14.99, 11.36, 14.93, 10.96, 14.81, 10.57, 14.64, 10.21, 14.41,
    9.88, 14.12, 9.59, 13.79, 9.36, 13.43, 9.19, 13.04, 9.07, 12.64, 9.01, 12.23, 9.01, 11.82, 9.06, 11.41, 9.17, 11.01, 9.34, 10.62,
    9.56, 10.25, 9.84, 9.91, 59.0, 17.48, 17.5, 17.07, 17.73, 16.66, 17.94, 16.24, 18.13, 15.81, 18.3, 15.37, 18.46, 14.93, 18.59, 14.49,
    18.71, 14.04, 18.8, 13.59, 18.88, 13.14, 18.94, 12.68, 18.98, 12.23, 19.0, 11.77, 19.0, 11.31, 18.98, 10.85, 18.94, 10.4, 18.88, 9.94,
    18.8, 9.49, 18.7, 9.04, 18.58, 8.59, 18.45, 8.15, 18.29, 7.72, 18.11, 7.3, 17.92, 6.89, 17.71, 6.49, 17.48, 6.1, 17.24, 5.72,
    16.98, 5.36, 16.7, 5.0, 16.41, 4.66, 16.11, 4.34, 15.79, 4.02, 15.45, 3.72, 15.11, 3.44, 14.75, 3.17, 14.38, 2.91, 13.99, 2.68,
    13.6, 2.45, 13.19, 2.25, 12.78, 2.06, 12.35, 2.01, 12.12, 2.01, 11.88, 2.06, 11.65, 2.25, 11.23, 2.45, 10.81, 2.67, 10.4, 2.91,
    10.01, 3.16, 9.63, 3.43, 9.25, 3.72, 8.89, 4.02, 8.55, 4.33, 8.21, 4.66, 7.89, 5.01, 7.58, 5.36, 7.29, 5.73, 7.02, 6.11,
    6.75, 6.51, 6.51, 2.0, 2.0, 2.0, 22.0, 22.0, 9.0, 2.0, 10.0, 8.0, 10.01, 8.0, 2.0, 12.0, 12.0, 12.01, 12.0, 2.0,
    14.0, 8.0, 14.01, 8.0, 2.0, 16.0, 12.0, 16.01, 12.0, 2.0, 18.0, 8.0, 18.01, 8.0, 2.0, 6.0, 8.0, 6.01, 8.0, 2.0,
    7.0, 16.0, 17.0, 16.0, 2.0, 8.0, 12.0, 8.01, 12.0, 34.0, 4.0, 4.0, 20.0, 4.0, 20.46, 4.05, 20.88, 4.2, 21.25, 4.44,
    21.56, 4.75, 21.8, 5.12, 21.95, 5.54, 22.0, 6.0, 22.0, 18.0, 21.95, 18.46, 21.8, 18.88, 21.56, 19.25, 21.25, 19.56, 20.88, 19.8,
    20.46, 19.95, 20.0, 20.0, 4.0, 20.0, 3.54, 19.95, 3.12, 19.8, 2.75, 19.56, 2.44, 19.25, 2.2, 18.88, 2.05, 18.46, 2.0, 18.0,
    2.0, 6.0, 2.05, 5.54, 2.2, 5.12, 2.44, 4.75, 2.75, 4.44, 3.12, 4.2, 3.54, 4.05, 4.0, 4.0, 4.0, 4.0, 2.0, 102.0,
    12.0, 2.0, 12.0, 2.0, 12.48, 2.02, 12.95, 2.06, 13.41, 2.14, 13.86, 2.25, 14.3, 2.39, 14.73, 2.55, 15.14, 2.74, 15.53, 2.96,
    15.91, 3.2, 16.28, 3.46, 16.62, 3.74, 16.95, 4.05, 17.26, 4.38, 17.54, 4.72, 17.8, 5.09, 18.04, 5.47, 18.26, 5.86, 18.45, 6.27,
    18.61, 6.7, 18.75, 7.14, 18.86, 7.59, 18.94, 8.05, 18.98, 8.52, 19.0, 9.0, 19.0, 15.0, 18.98, 15.48, 18.94, 15.95, 18.86, 16.41,
    18.75, 16.86, 18.61, 17.3, 18.45, 17.73, 18.26, 18.14, 18.04, 18.53, 17.8, 18.91, 17.54, 19.28, 17.26, 19.62, 16.95, 19.95, 16.62, 20.26,
    16.28, 20.54, 15.91, 20.8, 15.53, 21.04, 15.14, 21.26, 14.73, 21.45, 14.3, 21.61, 13.86, 21.75, 13.41, 21.86, 12.95, 21.94, 12.48, 21.98,
    12.0, 22.0, 12.0, 22.0, 11.52, 21.98, 11.05, 21.94, 10.59, 21.86, 10.14, 21.75, 9.7, 21.61, 9.27, 21.45, 8.86, 21.26, 8.47, 21.04,
    8.09, 20.8, 7.72, 20.54, 7.38, 20.26, 7.05, 19.95, 6.74, 19.62, 6.46, 19.28, 6.2, 18.91, 5.96, 18.53, 5.74, 18.14, 5.55, 17.73,
    5.39, 17.3, 5.25, 16.86, 5.14, 16.41, 5.06, 15.95, 5.02, 15.48, 5.0, 15.0, 5.0, 9.0, 5.02, 8.52, 5.06, 8.05, 5.14, 7.59,
    5.25, 7.14, 5.39, 6.7, 5.55, 6.27, 5.74, 5.86, 5.96, 5.47, 6.2, 5.09, 6.46, 4.72, 6.74, 4.38, 7.05, 4.05, 7.38, 3.74,
    7.72, 3.46, 8.09, 3.2, 8.47, 2.96, 8.86, 2.74, 9.27, 2.55, 9.7, 2.39, 10.14, 2.25, 10.59, 2.14, 11.05, 2.06, 11.52, 2.02,
    12.0, 2.0, 12.0, 2.0, 2.0, 12.0, 6.0, 12.0, 10.0, 5.0, 114.0, 12.0, 22.0, 11.32, 21.98, 10.64, 21.91, 9.98, 21.8, 9.34,
    21.64, 8.72, 21.45, 8.11, 21.21, 7.52, 20.94, 6.95, 20.63, 6.41, 20.29, 5.89, 19.92, 5.4, 19.51, 4.93, 19.07, 4.49, 18.6, 4.08,
    18.11, 3.71, 17.59, 3.37, 17.05, 3.06, 16.48, 2.79, 15.89, 2.55, 15.28, 2.36, 14.66, 2.2, 14.02, 2.09, 13.36, 2.02, 12.68, 2.0,
    12.0, 2.02, 11.32, 2.09, 10.64, 2.2, 9.98, 2.36, 9.34, 2.55, 8.72, 2.79, 8.11, 3.06, 7.52, 3.37, 6.95, 3.71, 6.41, 4.08,
    5.89, 4.49, 5.4, 4.93, 4.93, 5.4, 4.49, 5.89, 4.08, 6.41, 3.71, 6.95, 3.37, 7.52, 3.06, 8.11, 2.79, 8.72, 2.55, 9.34,
    2.36, 9.98, 2.2, 10.64, 2.09, 11.32, 2.02, 12.0, 2.0, 12.68, 2.02, 13.36, 2.08, 14.02, 2.18, 14.66, 2.32, 15.28, 2.5, 15.89,
    2.71, 16.48, 2.95, 17.05, 3.23, 17.59, 3.54, 18.11, 3.88, 18.6, 4.24, 19.07, 4.64, 19.51, 5.06, 19.92, 5.5, 20.29, 5.97, 20.63,
    6.46, 20.94, 6.97, 21.21, 7.5, 21.45, 8.04, 21.64, 8.61, 21.8, 9.19, 21.91, 9.78, 21.98, 10.38, 22.0, 11.0, 21.98, 11.46, 21.92,
    11.9, 21.82, 12.33, 21.69, 12.74, 21.52, 13.14, 21.32, 13.52, 21.09, 13.88, 20.82, 14.22, 20.54, 14.54, 20.22, 14.82, 19.88, 15.09, 19.52,
    15.32, 19.14, 15.52, 18.74, 15.69, 18.33, 15.82, 17.9, 15.92, 17.46, 15.98, 17.0, 16.0, 14.75, 16.0, 14.36, 16.04, 14.0, 16.17, 13.67,
    16.37, 13.4, 16.64, 13.18, 16.97, 13.05, 17.33, 13.0, 17.72, 13.03, 18.1, 13.15, 18.46, 13.35, 18.8, 13.65, 19.2, 13.85, 19.54, 13.97,
    19.9, 14.0, 20.28, 13.95, 20.67, 13.82, 21.03, 13.6, 21.36, 13.33, 21.63, 13.0, 21.83, 12.64, 21.96, 12.25, 22.0, 12.0, 22.0, -14.0,
    14.0, 6.5, 13.93, 6.75, 13.75, 6.93, 13.5, 7.0, 13.25, 6.93, 13.07, 6.75, 13.0, 6.5, 13.07, 6.25, 13.25, 6.07, 13.5, 6.0,
    13.75, 6.07, 13.93, 6.25, 14.0, 6.5, 14.0, 6.5, -14.0, 18.0, 10.5, 17.93, 10.75, 17.75, 10.93, 17.5, 11.0, 17.25, 10.93, 17.07,
    10.75, 17.0, 10.5, 17.07, 10.25, 17.25, 10.07, 17.5, 10.0, 17.75, 10.07, 17.93, 10.25, 18.0, 10.5, 18.0, 10.5, -14.0, 7.0, 12.5,
    6.93, 12.75, 6.75, 12.93, 6.5, 13.0, 6.25, 12.93, 6.07, 12.75, 6.0, 12.5, 6.07, 12.25, 6.25, 12.07, 6.5, 12.0, 6.75, 12.07,
    6.93, 12.25, 7.0, 12.5, 7.0, 12.5, -14.0, 9.0, 7.5, 8.93, 7.75, 8.75, 7.93, 8.5, 8.0, 8.25, 7.93, 8.07, 7.75, 8.0,
    7.5, 8.07, 7.25, 8.25, 7.07, 8.5, 7.0, 8.75, 7.07, 8.93, 7.25, 9.0, 7.5, 9.0, 7.5, 4.0, 22.0, 4.0, 3.0, 9.0,
    3.0, 9.39, 3.08, 9.71, 3.29, 9.92, 3.61, 10.0, 4.0, 10.0, 11.0, 9.92, 11.39, 9.71, 11.71, 9.39, 11.92, 9.0, 12.0, 4.0,
    12.0, 3.61, 11.92, 3.29, 11.71, 3.08, 11.39, 3.0, 11.0, 3.0, 4.0, 3.08, 3.61, 3.29, 3.29, 3.61, 3.08, 4.0, 3.0, 4.0,
    3.0, 22.0, 15.0, 3.0, 20.0, 3.0, 20.39, 3.08, 20.71, 3.29, 20.92, 3.61, 21.0, 4.0, 21.0, 7.0, 20.92, 7.39, 20.71, 7.71,
    20.39, 7.92, 20.0, 8.0, 15.0, 8.0, 14.61, 7.92, 14.29, 7.71, 14.08, 7.39, 14.0, 7.0, 14.0, 4.0, 14.08, 3.61, 14.29, 3.29,
    14.61, 3.08, 15.0, 3.0, 15.0, 3.0, 22.0, 15.0, 12.0, 20.0, 12.0, 20.39, 12.08, 20.71, 12.29, 20.92, 12.61, 21.0, 13.0, 21.0,
    20.0, 20.92, 20.39, 20.71, 20.71, 20.39, 20.92, 20.0, 21.0, 15.0, 21.0, 14.61, 20.92, 14.29, 20.71, 14.08, 20.39, 14.0, 20.0, 14.0,
    13.0, 14.08, 12.61, 14.29, 12.29, 14.61, 12.08, 15.0, 12.0, 15.0, 12.0, 22.0, 4.0, 16.0, 9.0, 16.0, 9.39, 16.08, 9.71, 16.29,
    9.92, 16.61, 10.0, 17.0, 10.0, 20.0, 9.92, 20.39, 9.71, 20.71, 9.39, 20.92, 9.0, 21.0, 4.0, 21.0, 3.61, 20.92, 3.29, 20.71,
    3.08, 20.39, 3.0, 20.0, 3.0, 17.0, 3.08, 16.61, 3.29, 16.29, 3.61, 16.08, 4.0, 16.0, 4.0, 16.0, 4.0, 22.0, 4.0, 3.0,
    9.0, 3.0, 9.39, 3.08, 9.71, 3.29, 9.92, 3.61, 10.0, 4.0, 10.0, 9.0, 9.92, 9.39, 9.71, 9.71, 9.39, 9.92, 9.0, 10.0,
    4.0, 10.0, 3.61, 9.92, 3.29, 9.71, 3.08, 9.39, 3.0, 9.0, 3.0, 4.0, 3.08, 3.61, 3.29, 3.29, 3.61, 3.08, 4.0, 3.0,
    4.0, 3.0, 22.0, 15.0, 3.0, 20.0, 3.0, 20.39, 3.08, 20.71, 3.29, 20.92, 3.61, 21.0, 4.0, 21.0, 9.0, 20.92, 9.39, 20.71,
    9.71, 20.39, 9.92, 20.0, 10.0, 15.0, 10.0, 14.61, 9.92, 14.29, 9.71, 14.08, 9.39, 14.0, 9.0, 14.0, 4.0, 14.08, 3.61, 14.29,
    3.29, 14.61, 3.08, 15.0, 3.0, 15.0, 3.0, 22.0, 15.0, 14.0, 20.0, 14.0, 20.39, 14.08, 20.71, 14.29, 20.92, 14.61, 21.0, 15.0,
    21.0, 20.0, 20.92, 20.39, 20.71, 20.71, 20.39, 20.92, 20.0, 21.0, 15.0, 21.0, 14.61, 20.92, 14.29, 20.71, 14.08, 20.39, 14.0, 20.0,
    14.0, 15.0, 14.08, 14.61, 14.29, 14.29, 14.61, 14.08, 15.0, 14.0, 15.0, 14.0, 22.0, 4.0, 14.0, 9.0, 14.0, 9.39, 14.08, 9.71,
    14.29, 9.92, 14.61, 10.0, 15.0, 10.0, 20.0, 9.92, 20.39, 9.71, 20.71, 9.39, 20.92, 9.0, 21.0, 4.0, 21.0, 3.61, 20.92, 3.29,
    20.71, 3.08, 20.39, 3.0, 20.0, 3.0, 15.0, 3.08, 14.61, 3.29, 14.29, 3.61, 14.08, 4.0, 14.0, 4.0, 14.0, 3.0, 34.0, 4.0,
    3.0, 20.0, 3.0, 20.46, 3.05, 20.88, 3.2, 21.25, 3.44, 21.56, 3.75, 21.8, 4.12, 21.95, 4.54, 22.0, 5.0, 22.0, 15.0, 21.95,
    15.46, 21.8, 15.88, 21.56, 16.25, 21.25, 16.56, 20.88, 16.8, 20.46, 16.95, 20.0, 17.0, 4.0, 17.0, 3.54, 16.95, 3.12, 16.8, 2.75,
    16.56, 2.44, 16.25, 2.2, 15.88, 2.05, 15.46, 2.0, 15.0, 2.0, 5.0, 2.05, 4.54, 2.2, 4.12, 2.44, 3.75, 2.75, 3.44, 3.12,
    3.2, 3.54, 3.05, 4.0, 3.0, 4.0, 3.0, 2.0, 8.0, 21.0, 16.0, 21.0, 2.0, 12.0, 17.0, 12.0, 21.0, 9.0, 58.0, 16.0,
    12.0, 15.97, 12.47, 15.89, 12.92, 15.77, 13.35, 15.59, 13.76, 15.38, 14.15, 15.12, 14.5, 14.83, 14.83, 14.5, 15.12, 14.15, 15.38, 13.76,
    15.59, 13.35, 15.77, 12.92, 15.89, 12.47, 15.97, 12.0, 16.0, 11.53, 15.97, 11.08, 15.89, 10.65, 15.77, 10.24, 15.59, 9.85, 15.38, 9.5,
    15.12, 9.17, 14.83, 8.88, 14.5, 8.62, 14.15, 8.41, 13.76, 8.23, 13.35, 8.11, 12.92, 8.03, 12.47, 8.0, 12.0, 8.03, 11.53, 8.11,
    11.08, 8.23, 10.65, 8.41, 10.24, 8.62, 9.85, 8.88, 9.5, 9.17, 9.17, 9.5, 8.88, 9.85, 8.62, 10.24, 8.41, 10.65, 8.23, 11.08,
    8.11, 11.53, 8.03, 12.0, 8.0, 12.47, 8.03, 12.92, 8.11, 13.35, 8.23, 13.76, 8.41, 14.15, 8.62, 14.5, 8.88, 14.83, 9.17, 15.12,
    9.5, 15.38, 9.85, 15.59, 10.24, 15.77, 10.65, 15.89, 11.08, 15.97, 11.53, 16.0, 12.0, 16.0, 12.0, 2.0, 12.0, 2.0, 12.0, 4.0,
    2.0, 12.0, 20.0, 12.0, 22.0, 2.0, 4.93, 4.93, 6.34, 6.34, 2.0, 17.66, 17.66, 19.07, 19.07, 2.0, 2.0, 12.0, 4.0, 12.0,
    2.0, 20.0, 12.0, 22.0, 12.0, 2.0, 6.34, 17.66, 4.93, 19.07, 2.0, 19.07, 4.93, 17.66, 6.34, 1.0, 115.0, 20.98, 12.48, 20.93,
    13.08, 20.84, 13.67, 20.71, 14.24, 20.55, 14.8, 20.36, 15.34, 20.13, 15.87, 19.86, 16.38, 19.57, 16.86, 19.25, 17.33, 18.9, 17.77, 18.53,
    18.19, 18.13, 18.59, 17.7, 18.96, 17.26, 19.3, 16.79, 19.62, 16.3, 19.91, 15.8, 20.16, 15.27, 20.39, 14.73, 20.58, 14.18, 20.74, 13.61,
    20.86, 13.03, 20.94, 12.44, 20.99, 11.84, 21.0, 11.24, 20.97, 10.65, 20.9, 10.07, 20.79, 9.51, 20.65, 8.96, 20.47, 8.42, 20.26, 7.91,
    20.02, 7.41, 19.75, 6.93, 19.44, 6.48, 19.11, 6.04, 18.75, 5.63, 18.37, 5.25, 17.96, 4.89, 17.52, 4.56, 17.07, 4.25, 16.59, 3.98,
    16.09, 3.74, 15.58, 3.53, 15.04, 3.35, 14.49, 3.21, 13.93, 3.1, 13.35, 3.03, 12.76, 3.0, 12.16, 3.01, 11.56, 3.06, 10.97, 3.14,
    10.39, 3.26, 9.82, 3.42, 9.27, 3.61, 8.73, 3.84, 8.2, 4.09, 7.7, 4.38, 7.21, 4.7, 6.74, 5.04, 6.3, 5.41, 5.87, 5.81,
    5.47, 6.23, 5.1, 6.67, 4.75, 7.14, 4.43, 7.62, 4.14, 8.13, 3.87, 8.65, 3.64, 9.2, 3.45, 9.75, 3.29, 10.33, 3.16, 10.91,
    3.07, 11.51, 3.02, 11.84, 3.14, 12.0, 3.45, 11.91, 3.82, 11.68, 4.22, 11.49, 4.63, 11.33, 5.05, 11.2, 5.48, 11.1, 5.92, 11.04,
    6.36, 11.01, 6.8, 11.01, 7.24, 11.04, 7.68, 11.11, 8.11, 11.2, 8.54, 11.33, 8.96, 11.49, 9.38, 11.69, 9.78, 11.91, 10.17, 12.16,
    10.54, 12.44, 10.9, 12.76, 11.24, 13.1, 11.55, 13.45, 11.84, 13.83, 12.09, 14.22, 12.31, 14.62, 12.5, 15.03, 12.67, 15.46, 12.79, 15.89,
    12.89, 16.32, 12.96, 16.76, 12.99, 17.2, 12.99, 17.64, 12.96, 18.08, 12.9, 18.52, 12.8, 18.95, 12.67, 19.37, 12.51, 19.78, 12.32, 20.18,
    12.09, 20.55, 12.0, 20.86, 12.15, 20.98, 12.48, 1.0, 3.0, 20.0, 6.0, 9.0, 17.0, 4.0, 12.0, 2.0, 2.0, 18.0, 6.0, 6.0,
    18.0, 2.0, 6.0, 6.0, 18.0, 18.0, 2.0, 2.0, 5.0, 12.0, 19.0, 12.0, 2.0, 12.0, 5.0, 12.0, 19.0, 1.0, 2.0, 5.0,
    12.0, 19.0, 12.0, 1.0, 3.0, 6.0, 9.0, 12.0, 15.0, 18.0, 9.0, 1.0, 3.0, 18.0, 15.0, 12.0, 9.0, 6.0, 15.0, 1.0,
    3.0, 15.0, 18.0, 9.0, 12.0, 15.0, 6.0, 1.0, 3.0, 9.0, 18.0, 15.0, 12.0, 9.0, 6.0, 3.0, 98.0, 22.0, 12.0, 21.98,
    12.68, 21.91, 13.36, 21.8, 14.02, 21.64, 14.66, 21.45, 15.28, 21.21, 15.89, 20.94, 16.48, 20.63, 17.05, 20.29, 17.59, 19.92, 18.11, 19.51,
    18.6, 19.07, 19.07, 18.6, 19.51, 18.11, 19.92, 17.59, 20.29, 17.05, 20.63, 16.48, 20.94, 15.89, 21.21, 15.28, 21.45, 14.66, 21.64, 14.02,
    21.8, 13.36, 21.91, 12.68, 21.98, 12.0, 22.0, 11.32, 21.98, 10.64, 21.91, 9.98, 21.8, 9.34, 21.64, 8.72, 21.45, 8.11, 21.21, 7.52,
    20.94, 6.95, 20.63, 6.41, 20.29, 5.89, 19.92, 5.4, 19.51, 4.93, 19.07, 4.49, 18.6, 4.08, 18.11, 3.71, 17.59, 3.37, 17.05, 3.06,
    16.48, 2.79, 15.89, 2.55, 15.28, 2.36, 14.66, 2.2, 14.02, 2.09, 13.36, 2.02, 12.68, 2.0, 12.0, 2.02, 11.32, 2.09, 10.64, 2.2,
    9.98, 2.36, 9.34, 2.55, 8.72, 2.79, 8.11, 3.06, 7.52, 3.37, 6.95, 3.71, 6.41, 4.08, 5.89, 4.49, 5.4, 4.93, 4.93, 5.4,
    4.49, 5.89, 4.08, 6.41, 3.71, 6.95, 3.37, 7.52, 3.06, 8.11, 2.79, 8.72, 2.55, 9.34, 2.36, 9.98, 2.2, 10.64, 2.09, 11.32,
    2.02, 12.0, 2.0, 12.68, 2.02, 13.36, 2.09, 14.02, 2.2, 14.66, 2.36, 15.28, 2.55, 15.89, 2.79, 16.48, 3.06, 17.05, 3.37, 17.59,
    3.71, 18.11, 4.08, 18.6, 4.49, 19.07, 4.93, 19.51, 5.4, 19.92, 5.89, 20.29, 6.41, 20.63, 6.95, 20.94, 7.52, 21.21, 8.11, 21.45,
    8.72, 21.64, 9.34, 21.8, 9.98, 21.91, 10.64, 21.98, 11.32, 22.0, 12.0, 22.0, 12.0, 2.0, 12.0, 16.0, 12.0, 12.0, 2.0, 12.0,
    8.0, 12.01, 8.0, 3.0, 98.0, 22.0, 12.0, 21.98, 12.68, 21.91, 13.36, 21.8, 14.02, 21.64, 14.66, 21.45, 15.28, 21.21, 15.89, 20.94,
    16.48, 20.63, 17.05, 20.29, 17.59, 19.92, 18.11, 19.51, 18.6, 19.07, 19.07, 18.6, 19.51, 18.11, 19.92, 17.59, 20.29, 17.05, 20.63, 16.48,
    20.94, 15.89, 21.21, 15.28, 21.45, 14.66, 21.64, 14.02, 21.8, 13.36, 21.91, 12.68, 21.98, 12.0, 22.0, 11.32, 21.98, 10.64, 21.91, 9.98,
    21.8, 9.34, 21.64, 8.72, 21.45, 8.11, 21.21, 7.52, 20.94, 6.95, 20.63, 6.41, 20.29, 5.89, 19.92, 5.4, 19.51, 4.93, 19.07, 4.49,
    18.6, 4.08, 18.11, 3.71, 17.59, 3.37, 17.05, 3.06, 16.48, 2.79, 15.89, 2.55, 15.28, 2.36, 14.66, 2.2, 14.02, 2.09, 13.36, 2.02,
    12.68, 2.0, 12.0, 2.02, 11.32, 2.09, 10.64, 2.2, 9.98, 2.36, 9.34, 2.55, 8.72, 2.79, 8.11, 3.06, 7.52, 3.37, 6.95, 3.71,
    6.41, 4.08, 5.89, 4.49, 5.4, 4.93, 4.93, 5.4, 4.49, 5.89, 4.08, 6.41, 3.71, 6.95, 3.37, 7.52, 3.06, 8.11, 2.79, 8.72,
    2.55, 9.34, 2.36, 9.98, 2.2, 10.64, 2.09, 11.32, 2.02, 12.0, 2.0, 12.68, 2.02, 13.36, 2.09, 14.02, 2.2, 14.66, 2.36, 15.28,
    2.55, 15.89, 2.79, 16.48, 3.06, 17.05, 3.37, 17.59, 3.71, 18.11, 4.08, 18.6, 4.49, 19.07, 4.93, 19.51, 5.4, 19.92, 5.89, 20.29,
    6.41, 20.63, 6.95, 20.94, 7.52, 21.21, 8.11, 21.45, 8.72, 21.64, 9.34, 21.8, 9.98, 21.91, 10.64, 21.98, 11.32, 22.0, 12.0, 22.0,
    12.0, 2.0, 12.0, 8.0, 12.0, 12.0, 2.0, 12.0, 16.0, 12.01, 16.0, 3.0, 34.0, 21.73, 18.0, 13.73, 4.0, 13.48, 3.65, 13.17,
    3.37, 12.81, 3.16, 12.41, 3.03, 11.99, 2.98, 11.57, 3.03, 11.17, 3.16, 10.81, 3.37, 10.5, 3.65, 10.25, 4.0, 2.25, 18.0, 2.08,
    18.39, 1.99, 18.8, 1.99, 19.21, 2.08, 19.62, 2.25, 20.01, 2.51, 20.35, 2.82, 20.63, 3.18, 20.83, 3.58, 20.96, 4.0, 21.0, 20.0,
    21.0, 20.42, 20.96, 20.82, 20.83, 21.17, 20.62, 21.48, 20.34, 21.73, 20.0, 21.9, 19.61, 21.99, 19.21, 21.99, 18.79, 21.9, 18.39, 21.73,
    18.0, 2.0, 12.0, 9.0, 12.0, 13.0, 2.0, 12.0, 17.0, 12.01, 17.0, 1.0, 66.0, 11.52, 2.3, 11.64, 2.14, 11.81, 2.04, 12.0,
    2.0, 12.19, 2.04, 12.36, 2.14, 12.48, 2.3, 14.79, 6.97, 15.0, 7.32, 15.28, 7.62, 15.61, 7.86, 15.98, 8.03, 16.38, 8.13, 21.55,
    8.89, 21.73, 8.95, 21.88, 9.08, 21.97, 9.25, 22.0, 9.44, 21.95, 9.63, 21.84, 9.79, 18.11, 13.43, 17.84, 13.75, 17.64, 14.1, 17.51,
    14.49, 17.46, 14.9, 17.49, 15.31, 18.38, 20.45, 18.37, 20.65, 18.3, 20.83, 18.16, 20.97, 17.99, 21.06, 17.79, 21.07, 17.61, 21.01, 12.98,
    18.58, 12.6, 18.43, 12.2, 18.35, 11.79, 18.35, 11.39, 18.43, 11.01, 18.58, 6.39, 21.01, 6.21, 21.07, 6.01, 21.05, 5.84, 20.97, 5.7,
    20.83, 5.63, 20.65, 5.63, 20.45, 6.51, 15.31, 6.54, 14.9, 6.49, 14.49, 6.36, 14.11, 6.16, 13.75, 5.89, 13.43, 2.16, 9.8, 2.05,
    9.63, 2.0, 9.44, 2.02, 9.25, 2.12, 9.08, 2.27, 8.95, 2.45, 8.89, 7.62, 8.13, 8.02, 8.04, 8.39, 7.86, 8.72, 7.62, 9.0,
    7.33, 9.21, 6.97, 11.52, 2.3, 1.0, 105.0, 2.0, 9.5, 2.02, 9.05, 2.07, 8.6, 2.16, 8.17, 2.29, 7.75, 2.44, 7.34, 2.63,
    6.94, 2.85, 6.57, 3.1, 6.21, 3.37, 5.87, 3.67, 5.55, 4.0, 5.26, 4.35, 4.99, 4.72, 4.75, 5.12, 4.54, 5.53, 4.36, 5.96,
    4.22, 6.4, 4.11, 6.83, 4.04, 7.27, 4.0, 7.71, 4.0, 8.15, 4.04, 8.58, 4.11, 9.0, 4.21, 9.41, 4.34, 9.82, 4.51, 10.21,
    4.71, 10.58, 4.94, 10.94, 5.21, 11.27, 5.5, 11.59, 5.82, 11.71, 5.92, 11.85, 5.98, 12.0, 6.0, 12.15, 5.98, 12.29, 5.92, 12.41,
    5.82, 12.72, 5.5, 13.06, 5.2, 13.42, 4.94, 13.79, 4.7, 14.18, 4.5, 14.59, 4.33, 15.0, 4.2, 15.43, 4.09, 15.86, 4.02, 16.29,
    3.99, 16.73, 3.99, 17.17, 4.02, 17.61, 4.1, 18.05, 4.2, 18.48, 4.35, 18.89, 4.53, 19.29, 4.74, 19.66, 4.98, 20.01, 5.25, 20.34,
    5.54, 20.64, 5.86, 20.91, 6.2, 21.16, 6.56, 21.38, 6.93, 21.56, 7.33, 21.72, 7.74, 21.84, 8.17, 21.93, 8.6, 21.98, 9.05, 22.0,
    9.5, 21.98, 9.98, 21.91, 10.45, 21.81, 10.9, 21.67, 11.33, 21.49, 11.75, 21.29, 12.15, 21.06, 12.55, 20.81, 12.93, 20.54, 13.3, 20.25,
    13.65, 19.95, 14.0, 19.64, 14.34, 19.32, 14.68, 19.0, 15.0, 13.51, 20.31, 13.2, 20.6, 12.83, 20.82, 12.43, 20.95, 12.01, 21.0, 11.59,
    20.96, 11.19, 20.83, 10.82, 20.62, 10.51, 20.33, 5.0, 15.0, 4.68, 14.68, 4.36, 14.34, 4.05, 14.0, 3.75, 13.66, 3.46, 13.3, 3.19,
    12.93, 2.94, 12.55, 2.71, 12.16, 2.51, 11.75, 2.33, 11.33, 2.19, 10.9, 2.09, 10.45, 2.02, 9.98, 2.0, 9.5, 2.0, 34.0, 5.0,
    11.0, 19.0, 11.0, 19.46, 11.05, 19.88, 11.2, 20.25, 11.44, 20.56, 11.75, 20.8, 12.12, 20.95, 12.54, 21.0, 13.0, 21.0, 20.0, 20.95,
    20.46, 20.8, 20.88, 20.56, 21.25, 20.25, 21.56, 19.88, 21.8, 19.46, 21.95, 19.0, 22.0, 5.0, 22.0, 4.54, 21.95, 4.12, 21.8, 3.75,
    21.56, 3.44, 21.25, 3.2, 20.88, 3.05, 20.46, 3.0, 20.0, 3.0, 13.0, 3.05, 12.54, 3.2, 12.12, 3.44, 11.75, 3.75, 11.44, 4.12,
    11.2, 4.54, 11.05, 5.0, 11.0, 5.0, 11.0, 39.0, 7.0, 11.0, 7.0, 7.0, 7.02, 6.54, 7.08, 6.1, 7.18, 5.67, 7.31, 5.26,
    7.48, 4.86, 7.68, 4.48, 7.91, 4.12, 8.18, 3.78, 8.46, 3.46, 8.78, 3.18, 9.12, 2.91, 9.48, 2.68, 9.86, 2.48, 10.26, 2.31,
    10.67, 2.18, 11.1, 2.08, 11.54, 2.02, 12.0, 2.0, 12.46, 2.02, 12.9, 2.08, 13.33, 2.18, 13.74, 2.31, 14.14, 2.48, 14.52, 2.68,
    14.88, 2.91, 15.22, 3.18, 15.54, 3.46, 15.82, 3.78, 16.09, 4.12, 16.32, 4.48, 16.52, 4.86, 16.69, 5.26, 16.82, 5.67, 16.92, 6.1,
    16.98, 6.54, 17.0, 7.0, 17.0, 11.0, 2.0, 34.0, 5.0, 11.0, 19.0, 11.0, 19.46, 11.05, 19.88, 11.2, 20.25, 11.44, 20.56, 11.75,
    20.8, 12.12, 20.95, 12.54, 21.0, 13.0, 21.0, 20.0, 20.95, 20.46, 20.8, 20.88, 20.56, 21.25, 20.25, 21.56, 19.88, 21.8, 19.46, 21.95,
    19.0, 22.0, 5.0, 22.0, 4.54, 21.95, 4.12, 21.8, 3.75, 21.56, 3.44, 21.25, 3.2, 20.88, 3.05, 20.46, 3.0, 20.0, 3.0, 13.0,
    3.05, 12.54, 3.2, 12.12, 3.44, 11.75, 3.75, 11.44, 4.12, 11.2, 4.54, 11.05, 5.0, 11.0, 5.0, 11.0, 36.0, 7.0, 11.0, 7.0,
    7.0, 7.02, 6.55, 7.08, 6.11, 7.17, 5.69, 7.3, 5.27, 7.47, 4.88, 7.67, 4.5, 7.89, 4.14, 8.15, 3.8, 8.43, 3.49, 8.74,
    3.2, 9.08, 2.94, 9.43, 2.7, 9.81, 2.5, 10.21, 2.32, 10.62, 2.19, 11.05, 2.08, 11.5, 2.02, 11.94, 1.99, 12.39, 2.01, 12.82,
    2.06, 13.24, 2.15, 13.66, 2.28, 14.05, 2.43, 14.43, 2.63, 14.79, 2.85, 15.13, 3.1, 15.45, 3.38, 15.75, 3.68, 16.02, 4.02, 16.26,
    4.37, 16.47, 4.75, 16.65, 5.15, 16.79, 5.56, 16.9, 6.0, 1.0, 45.0, 20.0, 20.0, 20.46, 19.95, 20.88, 19.8, 21.25, 19.56, 21.56,
    19.25, 21.8, 18.88, 21.95, 18.46, 22.0, 18.0, 22.0, 8.0, 21.95, 7.54, 21.8, 7.12, 21.56, 6.75, 21.25, 6.44, 20.88, 6.2, 20.46,
    6.05, 20.0, 6.0, 12.1, 6.0, 11.7, 5.96, 11.32, 5.85, 10.97, 5.66, 10.66, 5.41, 10.41, 5.1, 9.6, 3.9, 9.35, 3.59, 9.05,
    3.34, 8.7, 3.16, 8.33, 3.04, 7.93, 3.0, 4.0, 3.0, 3.54, 3.05, 3.12, 3.2, 2.75, 3.44, 2.44, 3.75, 2.2, 4.12, 2.05,
    4.54, 2.0, 5.0, 2.0, 18.0, 2.05, 18.46, 2.2, 18.88, 2.44, 19.25, 2.75, 19.56, 3.12, 19.8, 3.54, 19.95, 4.0, 20.0, 20.0,
    20.0, 2.0, 35.0, 6.0, 22.0, 5.54, 21.95, 5.12, 21.8, 4.75, 21.56, 4.44, 21.25, 4.2, 20.88, 4.05, 20.46, 4.0, 20.0, 4.0,
    4.0, 4.05, 3.54, 4.2, 3.12, 4.44, 2.75, 4.75, 2.44, 5.12, 2.2, 5.54, 2.05, 6.0, 2.0, 14.0, 2.0, 14.47, 2.05, 14.92,
    2.18, 15.34, 2.41, 15.7, 2.71, 19.29, 6.29, 19.59, 6.66, 19.82, 7.08, 19.95, 7.53, 20.0, 8.0, 20.0, 20.0, 19.95, 20.46, 19.8,
    20.88, 19.56, 21.25, 19.25, 21.56, 18.88, 21.8, 18.46, 21.95, 18.0, 22.0, 6.0, 22.0, 7.0, 14.0, 2.0, 14.0, 7.0, 14.08, 7.39,
    14.29, 7.71, 14.61, 7.92, 15.0, 8.0, 20.0, 8.0, 3.0, 35.0, 15.2, 3.0, 15.59, 3.04, 15.96, 3.16, 16.3, 3.35, 16.6, 3.6,
    20.4, 7.4, 20.65, 7.7, 20.84, 8.04, 20.96, 8.41, 21.0, 8.8, 21.0, 19.0, 20.95, 19.46, 20.8, 19.88, 20.56, 20.25, 20.25, 20.56,
    19.88, 20.8, 19.46, 20.95, 19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44, 20.25, 3.2, 19.88, 3.05, 19.46,
    3.0, 19.0, 3.0, 5.0, 3.05, 4.54, 3.2, 4.12, 3.44, 3.75, 3.75, 3.44, 4.12, 3.2, 4.54, 3.05, 5.0, 3.0, 15.2, 3.0,
    12.0, 17.0, 21.0, 17.0, 14.0, 16.92, 13.61, 16.71, 13.29, 16.39, 13.08, 16.0, 13.0, 8.0, 13.0, 7.61, 13.08, 7.29, 13.29, 7.08,
    13.61, 7.0, 14.0, 7.0, 21.0, 7.0, 7.0, 3.0, 7.0, 7.0, 7.08, 7.39, 7.29, 7.71, 7.61, 7.92, 8.0, 8.0, 15.0, 8.0,
    5.0, 2.0, 10.0, 11.0, 10.0, 17.0, 2.0, 14.0, 11.0, 14.0, 17.0, 18.0, 19.0, 6.0, 19.0, 20.0, 18.95, 20.46, 18.8, 20.88,
    18.56, 21.25, 18.25, 21.56, 17.88, 21.8, 17.46, 21.95, 17.0, 22.0, 7.0, 22.0, 6.54, 21.95, 6.12, 21.8, 5.75, 21.56, 5.44, 21.25,
    5.2, 20.88, 5.05, 20.46, 5.0, 20.0, 5.0, 6.0, 2.0, 3.0, 6.0, 21.0, 6.0, 18.0, 8.0, 6.0, 8.0, 4.0, 8.05, 3.54,
    8.2, 3.12, 8.44, 2.75, 8.75, 2.44, 9.12, 2.2, 9.54, 2.05, 10.0, 2.0, 14.0, 2.0, 14.46, 2.05, 14.88, 2.2, 15.25, 2.44,
    15.56, 2.75, 15.8, 3.12, 15.95, 3.54, 16.0, 4.0, 16.0, 6.0, 3.0, 2.0, 12.0, 15.0, 12.0, 3.0, 18.0, 21.0, 15.0, 21.0,
    19.0, 20.95, 19.46, 20.8, 19.88, 20.56, 20.25, 20.25, 20.56, 19.88, 20.8, 19.46, 20.95, 19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12,
    20.8, 3.75, 20.56, 3.44, 20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.0, 15.0, 3.0, 7.0, 10.0, 12.0, 15.0, 17.0, 10.0,
    3.0, 2.0, 12.0, 3.0, 12.0, 15.0, 3.0, 17.0, 8.0, 12.0, 3.0, 7.0, 8.0, 18.0, 21.0, 15.0, 21.0, 19.0, 20.95, 19.46,
    20.8, 19.88, 20.56, 20.25, 20.25, 20.56, 19.88, 20.8, 19.46, 20.95, 19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56,
    3.44, 20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.0, 15.0, 4.0, 42.0, 3.0, 12.0, 3.02, 11.38, 3.08, 10.78, 3.18, 10.19,
    3.32, 9.61, 3.5, 9.04, 3.71, 8.5, 3.95, 7.97, 4.23, 7.46, 4.54, 6.97, 4.88, 6.5, 5.24, 6.06, 5.64, 5.64, 6.06, 5.24,
    6.5, 4.88, 6.97, 4.54, 7.46, 4.23, 7.97, 3.95, 8.5, 3.71, 9.04, 3.5, 9.61, 3.32, 10.19, 3.18, 10.78, 3.08, 11.38, 3.02,
    12.0, 3.0, 12.47, 3.01, 12.94, 3.05, 13.4, 3.11, 13.86, 3.19, 14.31, 3.29, 14.76, 3.41, 15.2, 3.55, 15.63, 3.72, 16.06, 3.9,
    16.47, 4.11, 16.88, 4.33, 17.28, 4.57, 17.66, 4.84, 18.03, 5.12, 18.39, 5.42, 18.74, 5.74, 21.0, 8.0, 3.0, 21.0, 3.0, 21.0,
    8.0, 16.0, 8.0, 42.0, 21.0, 12.0, 20.98, 12.62, 20.92, 13.22, 20.82, 13.81, 20.68, 14.39, 20.5, 14.96, 20.29, 15.5, 20.05, 16.03,
    19.77, 16.54, 19.46, 17.03, 19.12, 17.5, 18.76, 17.94, 18.36, 18.36, 17.94, 18.76, 17.5, 19.12, 17.03, 19.46, 16.54, 19.77, 16.03, 20.05,
    15.5, 20.29, 14.96, 20.5, 14.39, 20.68, 13.81, 20.82, 13.22, 20.92, 12.62, 20.98, 12.0, 21.0, 11.53, 20.99, 11.06, 20.95, 10.6, 20.89,
    10.14, 20.81, 9.69, 20.71, 9.24, 20.59, 8.8, 20.45, 8.37, 20.28, 7.94, 20.1, 7.53, 19.89, 7.12, 19.67, 6.72, 19.43, 6.34, 19.16,
    5.97, 18.88, 5.61, 18.58, 5.26, 18.26, 3.0, 16.0, 3.0, 8.0, 16.0, 3.0, 16.0, 3.0, 21.0, 1.0, 34.0, 5.0, 5.0, 5.04,
    4.58, 5.17, 4.18, 5.38, 3.82, 5.66, 3.51, 6.0, 3.27, 6.39, 3.1, 6.8, 3.01, 7.21, 3.01, 7.62, 3.1, 8.01, 3.27, 20.0,
    10.27, 20.34, 10.52, 20.62, 10.83, 20.83, 11.19, 20.96, 11.58, 21.0, 12.0, 20.96, 12.42, 20.83, 12.81, 20.62, 13.17, 20.35, 13.48, 20.01,
    13.73, 8.01, 20.73, 7.62, 20.9, 7.21, 20.99, 6.8, 20.99, 6.39, 20.9, 6.0, 20.73, 5.66, 20.49, 5.38, 20.18, 5.17, 19.82, 5.04,
    19.42, 5.0, 19.0, 5.0, 5.0, 2.0, 22.0, 15.0, 3.0, 18.0, 3.0, 18.39, 3.08, 18.71, 3.29, 18.92, 3.61, 19.0, 4.0, 19.0,
    20.0, 18.92, 20.39, 18.71, 20.71, 18.39, 20.92, 18.0, 21.0, 15.0, 21.0, 14.61, 20.92, 14.29, 20.71, 14.08, 20.39, 14.0, 20.0, 14.0,
    4.0, 14.08, 3.61, 14.29, 3.29, 14.61, 3.08, 15.0, 3.0, 15.0, 3.0, 22.0, 6.0, 3.0, 9.0, 3.0, 9.39, 3.08, 9.71, 3.29,
    9.92, 3.61, 10.0, 4.0, 10.0, 20.0, 9.92, 20.39, 9.71, 20.71, 9.39, 20.92, 9.0, 21.0, 6.0, 21.0, 5.61, 20.92, 5.29, 20.71,
    5.08, 20.39, 5.0, 20.0, 5.0, 4.0, 5.08, 3.61, 5.29, 3.29, 5.61, 3.08, 6.0, 3.0, 6.0, 3.0, 3.0, 33.0, 11.0, 4.7,
    10.95, 4.43, 10.8, 4.21, 10.57, 4.05, 10.29, 4.0, 10.03, 4.05, 9.8, 4.2, 6.41, 7.59, 6.12, 7.81, 5.78, 7.95, 5.41, 8.0,
    3.0, 8.0, 2.61, 8.08, 2.29, 8.29, 2.08, 8.61, 2.0, 9.0, 2.0, 15.0, 2.08, 15.39, 2.29, 15.71, 2.61, 15.92, 3.0, 16.0,
    5.41, 16.0, 5.78, 16.05, 6.12, 16.19, 6.41, 16.41, 9.8, 19.8, 10.03, 19.95, 10.29, 20.0, 10.57, 19.95, 10.8, 19.79, 10.95, 19.57,
    11.0, 19.3, 11.0, 4.7, 15.0, 16.0, 9.0, 16.27, 9.39, 16.49, 9.8, 16.67, 10.22, 16.82, 10.66, 16.92, 11.1, 16.98, 11.55, 17.0,
    12.0, 16.98, 12.45, 16.92, 12.9, 16.82, 13.34, 16.67, 13.78, 16.49, 14.2, 16.27, 14.61, 16.0, 15.0, 31.0, 19.36, 18.36, 19.69, 18.02,
    20.0, 17.66, 20.29, 17.28, 20.55, 16.89, 20.8, 16.49, 21.02, 16.08, 21.22, 15.66, 21.4, 15.23, 21.56, 14.78, 21.69, 14.34, 21.8, 13.88,
    21.89, 13.42, 21.95, 12.95, 21.99, 12.48, 22.0, 12.0, 21.99, 11.52, 21.95, 11.05, 21.89, 10.58, 21.8, 10.12, 21.69, 9.66, 21.56, 9.22,
    21.4, 8.77, 21.22, 8.34, 21.02, 7.92, 20.8, 7.51, 20.55, 7.11, 20.29, 6.72, 20.0, 6.34, 19.69, 5.98, 19.36, 5.64, 4.0, 2.0,
    12.0, 20.0, 12.01, 20.0, 25.0, 2.0, 8.82, 2.73, 8.21, 3.48, 7.65, 4.26, 7.15, 5.06, 6.7, 5.89, 6.3, 6.73, 5.96, 7.58,
    5.66, 8.45, 5.42, 9.33, 5.24, 10.22, 5.11, 11.11, 5.03, 12.0, 5.0, 12.89, 5.03, 13.78, 5.11, 14.67, 5.24, 15.55, 5.42, 16.42,
    5.66, 17.27, 5.96, 18.11, 6.3, 18.94, 6.7, 19.74, 7.15, 20.52, 7.65, 21.27, 8.21, 22.0, 8.82, 25.0, 5.0, 12.86, 5.5, 12.4,
    6.02, 11.99, 6.56, 11.61, 7.12, 11.27, 7.69, 10.97, 8.28, 10.71, 8.88, 10.5, 9.49, 10.32, 10.11, 10.18, 10.74, 10.08, 11.37, 10.02,
    12.0, 10.0, 12.63, 10.02, 13.26, 10.08, 13.89, 10.18, 14.51, 10.32, 15.12, 10.5, 15.72, 10.71, 16.31, 10.97, 16.88, 11.27, 17.44, 11.61,
    17.98, 11.99, 18.5, 12.4, 19.0, 12.86, 19.0, 8.5, 16.43, 8.83, 16.13, 9.19, 15.86, 9.56, 15.64, 9.94, 15.44, 10.34, 15.28, 10.75,
    15.16, 11.16, 15.07, 11.58, 15.02, 12.0, 15.0, 12.42, 15.02, 12.84, 15.07, 13.25, 15.16, 13.66, 15.28, 14.06, 15.44, 14.44, 15.64, 14.81,
    15.86, 15.17, 16.13, 15.5, 16.43, 3.0, 98.0, 22.0, 12.0, 21.98, 12.68, 21.91, 13.36, 21.8, 14.02, 21.64, 14.66, 21.45, 15.28, 21.21,
    15.89, 20.94, 16.48, 20.63, 17.05, 20.29, 17.59, 19.92, 18.11, 19.51, 18.6, 19.07, 19.07, 18.6, 19.51, 18.11, 19.92, 17.59, 20.29, 17.05,
    20.63, 16.48, 20.94, 15.89, 21.21, 15.28, 21.45, 14.66, 21.64, 14.02, 21.8, 13.36, 21.91, 12.68, 21.98, 12.0, 22.0, 11.32, 21.98, 10.64,
    21.91, 9.98, 21.8, 9.34, 21.64, 8.72, 21.45, 8.11, 21.21, 7.52, 20.94, 6.95, 20.63, 6.41, 20.29, 5.89, 19.92, 5.4, 19.51, 4.93,
    19.07, 4.49, 18.6, 4.08, 18.11, 3.71, 17.59, 3.37, 17.05, 3.06, 16.48, 2.79, 15.89, 2.55, 15.28, 2.36, 14.66, 2.2, 14.02, 2.09,
    13.36, 2.02, 12.68, 2.0, 12.0, 2.02, 11.32, 2.09, 10.64, 2.2, 9.98, 2.36, 9.34, 2.55, 8.72, 2.79, 8.11, 3.06, 7.52, 3.37,
    6.95, 3.71, 6.41, 4.08, 5.89, 4.49, 5.4, 4.93, 4.93, 5.4, 4.49, 5.89, 4.08, 6.41, 3.71, 6.95, 3.37, 7.52, 3.06, 8.11,
    2.79, 8.72, 2.55, 9.34, 2.36, 9.98, 2.2, 10.64, 2.09, 11.32, 2.02, 12.0, 2.0, 12.68, 2.02, 13.36, 2.09, 14.02, 2.2, 14.66,
    2.36, 15.28, 2.55, 15.89, 2.79, 16.48, 3.06, 17.05, 3.37, 17.59, 3.71, 18.11, 4.08, 18.6, 4.49, 19.07, 4.93, 19.51, 5.4, 19.92,
    5.89, 20.29, 6.41, 20.63, 6.95, 20.94, 7.52, 21.21, 8.11, 21.45, 8.72, 21.64, 9.34, 21.8, 9.98, 21.91, 10.64, 21.98, 11.32, 22.0,
    12.0, 22.0, 12.0, 49.0, 12.0, 2.0, 11.36, 2.72, 10.78, 3.46, 10.25, 4.24, 9.78, 5.04, 9.36, 5.86, 9.0, 6.7, 8.7, 7.56,
    8.45, 8.43, 8.25, 9.31, 8.11, 10.2, 8.03, 11.1, 8.0, 12.0, 8.03, 12.9, 8.11, 13.8, 8.25, 14.69, 8.45, 15.57, 8.7, 16.44,
    9.0, 17.3, 9.36, 18.14, 9.78, 18.96, 10.25, 19.76, 10.78, 20.54, 11.36, 21.28, 12.0, 22.0, 12.64, 21.28, 13.22, 20.54, 13.75, 19.76,
    14.22, 18.96, 14.64, 18.14, 15.0, 17.3, 15.3, 16.44, 15.55, 15.57, 15.75, 14.69, 15.89, 13.8, 15.97, 12.9, 16.0, 12.0, 15.97, 11.1,
    15.89, 10.2, 15.75, 9.31, 15.55, 8.43, 15.3, 7.56, 15.0, 6.7, 14.64, 5.86, 14.22, 5.04, 13.75, 4.24, 13.22, 3.46, 12.64, 2.72,
    12.0, 2.0, 2.0, 2.0, 12.0, 22.0, 12.0, 2.0, 98.0, 22.0, 12.0, 21.98, 12.68, 21.91, 13.36, 21.8, 14.02, 21.64, 14.66, 21.45,
    15.28, 21.21, 15.89, 20.94, 16.48, 20.63, 17.05, 20.29, 17.59, 19.92, 18.11, 19.51, 18.6, 19.07, 19.07, 18.6, 19.51, 18.11, 19.92, 17.59,
    20.29, 17.05, 20.63, 16.48, 20.94, 15.89, 21.21, 15.28, 21.45, 14.66, 21.64, 14.02, 21.8, 13.36, 21.91, 12.68, 21.98, 12.0, 22.0, 11.32,
    21.98, 10.64, 21.91, 9.98, 21.8, 9.34, 21.64, 8.72, 21.45, 8.11, 21.21, 7.52, 20.94, 6.95, 20.63, 6.41, 20.29, 5.89, 19.92, 5.4,
    19.51, 4.93, 19.07, 4.49, 18.6, 4.08, 18.11, 3.71, 17.59, 3.37, 17.05, 3.06, 16.48, 2.79, 15.89, 2.55, 15.28, 2.36, 14.66, 2.2,
    14.02, 2.09, 13.36, 2.02, 12.68, 2.0, 12.0, 2.02, 11.32, 2.09, 10.64, 2.2, 9.98, 2.36, 9.34, 2.55, 8.72, 2.79, 8.11, 3.06,
    7.52, 3.37, 6.95, 3.71, 6.41, 4.08, 5.89, 4.49, 5.4, 4.93, 4.93, 5.4, 4.49, 5.89, 4.08, 6.41, 3.71, 6.95, 3.37, 7.52,
    3.06, 8.11, 2.79, 8.72, 2.55, 9.34, 2.36, 9.98, 2.2, 10.64, 2.09, 11.32, 2.02, 12.0, 2.0, 12.68, 2.02, 13.36, 2.09, 14.02,
    2.2, 14.66, 2.36, 15.28, 2.55, 15.89, 2.79, 16.48, 3.06, 17.05, 3.37, 17.59, 3.71, 18.11, 4.08, 18.6, 4.49, 19.07, 4.93, 19.51,
    5.4, 19.92, 5.89, 20.29, 6.41, 20.63, 6.95, 20.94, 7.52, 21.21, 8.11, 21.45, 8.72, 21.64, 9.34, 21.8, 9.98, 21.91, 10.64, 21.98,
    11.32, 22.0, 12.0, 22.0, 12.0, 3.0, 12.0, 6.0, 12.0, 12.0, 16.0, 14.0, 4.0, 2.0, 8.0, 2.0, 8.0, 5.0, 2.0, 16.0,
    2.0, 16.0, 5.0, 34.0, 5.0, 3.0, 19.0, 3.0, 19.46, 3.05, 19.88, 3.2, 20.25, 3.44, 20.56, 3.75, 20.8, 4.12, 20.95, 4.54,
    21.0, 5.0, 21.0, 19.0, 20.95, 19.46, 20.8, 19.88, 20.56, 20.25, 20.25, 20.56, 19.88, 20.8, 19.46, 20.95, 19.0, 21.0, 5.0, 21.0,
    4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44, 20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.0, 5.0, 3.05, 4.54, 3.2, 4.12,
    3.44, 3.75, 3.75, 3.44, 4.12, 3.2, 4.54, 3.05, 5.0, 3.0, 5.0, 3.0, 2.0, 3.0, 9.0, 21.0, 9.0, 3.0, 2.0, 12.0,
    4.0, 12.0, 20.0, 12.0, 4.0, 7.0, 4.0, 5.0, 4.08, 4.61, 4.29, 4.29, 4.61, 4.08, 5.0, 4.0, 19.0, 4.0, 19.39, 4.08,
    19.71, 4.29, 19.92, 4.61, 20.0, 5.0, 20.0, 7.0, 2.0, 9.0, 20.0, 15.0, 20.0, 3.0, 34.0, 5.0, 3.0, 19.0, 3.0, 19.46,
    3.05, 19.88, 3.2, 20.25, 3.44, 20.56, 3.75, 20.8, 4.12, 20.95, 4.54, 21.0, 5.0, 21.0, 19.0, 20.95, 19.46, 20.8, 19.88, 20.56,
    20.25, 20.25, 20.56, 19.88, 20.8, 19.46, 20.95, 19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44, 20.25, 3.2,
    19.88, 3.05, 19.46, 3.0, 19.0, 3.0, 5.0, 3.05, 4.54, 3.2, 4.12, 3.44, 3.75, 3.75, 3.44, 4.12, 3.2, 4.54, 3.05, 5.0,
    3.0, 5.0, 3.0, 30.0, 11.0, 9.0, 10.95, 9.46, 10.8, 9.88, 10.56, 10.25, 10.25, 10.56, 9.88, 10.8, 9.46, 10.95, 9.0, 11.0,
    8.54, 10.95, 8.12, 10.8, 7.75, 10.56, 7.44, 10.25, 7.2, 9.88, 7.05, 9.46, 7.0, 9.0, 7.05, 8.54, 7.2, 8.12, 7.44, 7.75,
    7.75, 7.44, 8.12, 7.2, 8.54, 7.05, 9.0, 7.0, 9.46, 7.05, 9.88, 7.2, 10.25, 7.44, 10.56, 7.75, 10.8, 8.12, 10.95, 8.54,
    11.0, 9.0, 11.0, 9.0, 10.0, 21.0, 15.0, 17.91, 11.91, 17.55, 11.63, 17.15, 11.44, 16.72, 11.34, 16.28, 11.34, 15.85, 11.44, 15.45,
    11.63, 15.09, 11.91, 6.0, 21.0, 2.0, 3.0, 16.0, 18.0, 22.0, 12.0, 16.0, 6.0, 3.0, 8.0, 6.0, 2.0, 12.0, 8.0, 18.0,
    2.0, 2.0, 12.0, 19.0, 20.0, 19.0, 3.0, 4.0, 17.0, 10.0, 11.0, 4.0, 5.0, 2.0, 34.0, 10.0, 8.0, 20.0, 8.0, 20.46,
    8.05, 20.88, 8.2, 21.25, 8.44, 21.56, 8.75, 21.8, 9.12, 21.95, 9.54, 22.0, 10.0, 22.0, 20.0, 21.95, 20.46, 21.8, 20.88, 21.56,
    21.25, 21.25, 21.56, 20.88, 21.8, 20.46, 21.95, 20.0, 22.0, 10.0, 22.0, 9.54, 21.95, 9.12, 21.8, 8.75, 21.56, 8.44, 21.25, 8.2,
    20.88, 8.05, 20.46, 8.0, 20.0, 8.0, 10.0, 8.05, 9.54, 8.2, 9.12, 8.44, 8.75, 8.75, 8.44, 9.12, 8.2, 9.54, 8.05, 10.0,
    8.0, 10.0, 8.0, 24.0, 4.0, 16.0, 3.54, 15.95, 3.12, 15.8, 2.75, 15.56, 2.44, 15.25, 2.2, 14.88, 2.05, 14.46, 2.0, 14.0,
    2.0, 4.0, 2.05, 3.54, 2.2, 3.12, 2.44, 2.75, 2.75, 2.44, 3.12, 2.2, 3.54, 2.05, 4.0, 2.0, 14.0, 2.0, 14.46, 2.05,
    14.88, 2.2, 15.25, 2.44, 15.56, 2.75, 15.8, 3.12, 15.95, 3.54, 16.0, 4.0, 2.0, 37.0, 21.18, 6.81, 21.47, 6.46, 21.7, 6.08,
    21.87, 5.67, 21.97, 5.25, 22.0, 4.82, 21.97, 4.39, 21.87, 3.96, 21.7, 3.56, 21.47, 3.17, 21.18, 2.82, 20.83, 2.53, 20.44, 2.3,
    20.04, 2.13, 19.61, 2.03, 19.18, 2.0, 18.75, 2.03, 18.33, 2.13, 17.92, 2.3, 17.54, 2.53, 17.19, 2.82, 3.84, 16.18, 3.63, 16.42,
    3.46, 16.7, 3.34, 17.0, 2.02, 21.36, 2.0, 21.53, 2.04, 21.7, 2.15, 21.85, 2.3, 21.96, 2.47, 22.0, 2.64, 21.98, 7.0, 20.66,
    7.3, 20.54, 7.58, 20.37, 7.83, 20.16, 21.18, 6.81, 2.0, 15.0, 5.0, 19.0, 9.0, 2.0, 57.0, 10.0, 13.0, 10.31, 13.37, 10.64,
    13.71, 11.01, 14.01, 11.4, 14.27, 11.82, 14.5, 12.25, 14.69, 12.7, 14.83, 13.17, 14.94, 13.65, 14.99, 14.13, 15.0, 14.6, 14.97, 15.07,
    14.89, 15.53, 14.77, 15.97, 14.6, 16.4, 14.4, 16.8, 14.15, 17.18, 13.86, 17.54, 13.54, 20.54, 10.54, 20.84, 10.2, 21.1, 9.85, 21.33,
    9.47, 21.52, 9.09, 21.67, 8.69, 21.79, 8.28, 21.88, 7.86, 21.93, 7.45, 21.94, 7.02, 21.92, 6.6, 21.86, 6.18, 21.77, 5.77, 21.65,
    5.36, 21.48, 4.97, 21.29, 4.58, 21.05, 4.22, 20.78, 3.86, 20.48, 3.53, 20.15, 3.23, 19.8, 2.96, 19.43, 2.73, 19.04, 2.53, 18.65,
    2.36, 18.24, 2.24, 17.83, 2.14, 17.41, 2.09, 16.99, 2.07, 16.57, 2.08, 16.15, 2.13, 15.73, 2.21, 15.32, 2.33, 14.92, 2.49, 14.54,
    2.68, 14.16, 2.91, 13.81, 3.17, 13.47, 3.47, 11.75, 5.18, 57.0, 14.0, 11.0, 13.69, 10.63, 13.36, 10.29, 12.99, 9.99, 12.6, 9.73,
    12.18, 9.5, 11.75, 9.31, 11.3, 9.17, 10.83, 9.06, 10.35, 9.01, 9.87, 9.0, 9.4, 9.03, 8.93, 9.11, 8.47, 9.23, 8.03, 9.4,
    7.6, 9.6, 7.2, 9.85, 6.82, 10.14, 6.46, 10.46, 3.46, 13.46, 3.16, 13.8, 2.9, 14.15, 2.67, 14.53, 2.48, 14.91, 2.33, 15.31,
    2.21, 15.72, 2.12, 16.14, 2.07, 16.55, 2.06, 16.98, 2.08, 17.4, 2.14, 17.82, 2.23, 18.23, 2.35, 18.64, 2.52, 19.03, 2.71, 19.42,
    2.95, 19.78, 3.22, 20.14, 3.52, 20.47, 3.85, 20.77, 4.2, 21.04, 4.57, 21.27, 4.96, 21.47, 5.35, 21.64, 5.76, 21.76, 6.17, 21.86,
    6.59, 21.91, 7.01, 21.93, 7.43, 21.92, 7.85, 21.87, 8.27, 21.79, 8.68, 21.67, 9.08, 21.51, 9.46, 21.32, 9.84, 21.09, 10.19, 20.83,
    10.53, 20.53, 12.24, 18.82, 1.0, 55.0, 15.91, 4.0, 16.0, 3.6, 15.97, 3.2, 15.84, 2.83, 15.61, 2.5, 15.3, 2.23, 14.93, 2.06,
    14.53, 2.0, 14.14, 2.05, 13.77, 2.19, 13.44, 2.44, 4.44, 11.44, 4.18, 11.8, 4.03, 12.21, 4.01, 12.64, 4.11, 13.07, 4.34, 13.45,
    4.67, 13.75, 5.06, 13.93, 5.5, 14.0, 9.5, 14.0, 9.66, 14.03, 9.8, 14.1, 9.91, 14.21, 9.98, 14.35, 10.0, 14.51, 9.97, 14.66,
    8.09, 20.0, 8.0, 20.4, 8.03, 20.8, 8.16, 21.17, 8.39, 21.5, 8.7, 21.77, 9.07, 21.94, 9.47, 22.0, 9.86, 21.95, 10.24, 21.81,
    10.56, 21.56, 19.56, 12.56, 19.83, 12.2, 19.97, 11.79, 19.99, 11.36, 19.89, 10.93, 19.66, 10.55, 19.33, 10.25, 18.94, 10.07, 18.5, 10.0,
    14.5, 10.0, 14.35, 9.97, 14.21, 9.9, 14.09, 9.79, 14.02, 9.65, 14.0, 9.49, 14.03, 9.33, 15.91, 4.0, 1.0, 96.0, 20.0, 13.0,
    19.98, 13.61, 19.93, 14.2, 19.84, 14.76, 19.72, 15.3, 19.57, 15.81, 19.39, 16.3, 19.18, 16.77, 18.94, 17.22, 18.67, 17.65, 18.38, 18.05,
    18.07, 18.44, 17.73, 18.81, 17.37, 19.15, 16.99, 19.49, 16.59, 19.8, 16.17, 20.1, 15.74, 20.38, 15.29, 20.64, 14.83, 20.89, 14.35, 21.13,
    13.86, 21.35, 13.36, 21.56, 12.86, 21.76, 12.34, 21.95, 12.12, 22.0, 11.89, 21.99, 11.67, 21.94, 11.15, 21.76, 10.64, 21.56, 10.14, 21.35,
    9.66, 21.13, 9.18, 20.89, 8.71, 20.64, 8.26, 20.37, 7.83, 20.09, 7.41, 19.8, 7.01, 19.48, 6.63, 19.15, 6.27, 18.81, 5.93, 18.44,
    5.62, 18.05, 5.33, 17.65, 5.06, 17.22, 4.82, 16.77, 4.61, 16.3, 4.43, 15.81, 4.28, 15.3, 4.16, 14.76, 4.07, 14.2, 4.02, 13.61,
    4.0, 13.0, 4.0, 6.0, 4.08, 5.61, 4.29, 5.29, 4.61, 5.08, 5.0, 5.0, 5.41, 4.98, 5.82, 4.94, 6.25, 4.86, 6.68, 4.76,
    7.12, 4.63, 7.56, 4.48, 8.0, 4.31, 8.44, 4.11, 8.87, 3.89, 9.29, 3.66, 9.71, 3.41, 10.11, 3.15, 10.51, 2.87, 10.88, 2.58,
    11.24, 2.28, 11.6, 2.07, 12.0, 2.0, 12.4, 2.07, 12.76, 2.28, 13.12, 2.58, 13.5, 2.87, 13.89, 3.15, 14.3, 3.42, 14.71, 3.66,
    15.14, 3.9, 15.57, 4.11, 16.01, 4.31, 16.44, 4.48, 16.88, 4.63, 17.32, 4.76, 17.75, 4.86, 18.18, 4.94, 18.59, 4.98, 19.0, 5.0,
    19.39, 5.08, 19.71, 5.29, 19.92, 5.61, 20.0, 6.0, 20.0, 13.0, 14.0, 2.0, 12.0, 20.0, 12.0, 22.0, 2.0, 12.0, 2.0, 12.0,
    4.0, 2.0, 17.0, 20.0, 17.0, 22.0, 2.0, 17.0, 2.0, 17.0, 4.0, 2.0, 2.0, 12.0, 4.0, 12.0, 2.0, 2.0, 17.0, 4.0,
    17.0, 2.0, 2.0, 7.0, 4.0, 7.0, 2.0, 20.0, 12.0, 22.0, 12.0, 2.0, 20.0, 17.0, 22.0, 17.0, 2.0, 20.0, 7.0, 22.0,
    7.0, 2.0, 7.0, 20.0, 7.0, 22.0, 2.0, 7.0, 2.0, 7.0, 4.0, 34.0, 6.0, 4.0, 18.0, 4.0, 18.46, 4.05, 18.88, 4.2,
    19.25, 4.44, 19.56, 4.75, 19.8, 5.12, 19.95, 5.54, 20.0, 6.0, 20.0, 18.0, 19.95, 18.46, 19.8, 18.88, 19.56, 19.25, 19.25, 19.56,
    18.88, 19.8, 18.46, 19.95, 18.0, 20.0, 6.0, 20.0, 5.54, 19.95, 5.12, 19.8, 4.75, 19.56, 4.44, 19.25, 4.2, 18.88, 4.05, 18.46,
    4.0, 18.0, 4.0, 6.0, 4.05, 5.54, 4.2, 5.12, 4.44, 4.75, 4.75, 4.44, 5.12, 4.2, 5.54, 4.05, 6.0, 4.0, 6.0, 4.0,
    22.0, 9.0, 8.0, 15.0, 8.0, 15.39, 8.08, 15.71, 8.29, 15.92, 8.61, 16.0, 9.0, 16.0, 15.0, 15.92, 15.39, 15.71, 15.71, 15.39,
    15.92, 15.0, 16.0, 9.0, 16.0, 8.61, 15.92, 8.29, 15.71, 8.08, 15.39, 8.0, 15.0, 8.0, 9.0, 8.08, 8.61, 8.29, 8.29, 8.61,
    8.08, 9.0, 8.0, 9.0, 8.0, 3.0, 90.0, 21.0, 5.0, 20.98, 5.22, 20.9, 5.44, 20.78, 5.66, 20.62, 5.87, 20.41, 6.07, 20.16,
    6.26, 19.88, 6.45, 19.55, 6.63, 19.19, 6.81, 18.79, 6.97, 18.36, 7.12, 17.9, 7.26, 17.42, 7.4, 16.9, 7.52, 16.36, 7.63, 15.79,
    7.72, 15.21, 7.8, 14.6, 7.87, 13.97, 7.93, 13.33, 7.97, 12.67, 7.99, 12.0, 8.0, 11.33, 7.99, 10.67, 7.97, 10.03, 7.93, 9.4,
    7.87, 8.79, 7.8, 8.21, 7.72, 7.64, 7.63, 7.1, 7.52, 6.58, 7.4, 6.1, 7.26, 5.64, 7.12, 5.21, 6.97, 4.81, 6.81, 4.45,
    6.63, 4.12, 6.45, 3.84, 6.26, 3.59, 6.07, 3.38, 5.87, 3.22, 5.66, 3.1, 5.44, 3.02, 5.22, 3.0, 5.0, 3.02, 4.78, 3.1,
    4.56, 3.22, 4.34, 3.38, 4.13, 3.59, 3.93, 3.84, 3.74, 4.12, 3.55, 4.45, 3.37, 4.81, 3.19, 5.21, 3.03, 5.64, 2.88, 6.1,
    2.74, 6.58, 2.6, 7.1, 2.48, 7.64, 2.37, 8.21, 2.28, 8.79, 2.2, 9.4, 2.13, 10.03, 2.07, 10.67, 2.03, 11.33, 2.01, 12.0,
    2.0, 12.67, 2.01, 13.33, 2.03, 13.97, 2.07, 14.6, 2.13, 15.21, 2.2, 15.79, 2.28, 16.36, 2.37, 16.9, 2.48, 17.42, 2.6, 17.9,
    2.74, 18.36, 2.88, 18.79, 3.03, 19.19, 3.19, 19.55, 3.37, 19.88, 3.55, 20.16, 3.74, 20.41, 3.93, 20.62, 4.13, 20.78, 4.34, 20.9,
    4.56, 20.98, 4.78, 21.0, 5.0, 21.0, 5.0, 47.0, 3.0, 5.0, 3.0, 19.0, 3.02, 19.22, 3.1, 19.44, 3.22, 19.66, 3.38, 19.87,
    3.59, 20.07, 3.84, 20.26, 4.12, 20.45, 4.45, 20.63, 4.81, 20.81, 5.21, 20.97, 5.64, 21.12, 6.1, 21.26, 6.58, 21.4, 7.1, 21.52,
    7.64, 21.63, 8.21, 21.72, 8.79, 21.8, 9.4, 21.87, 10.03, 21.93, 10.67, 21.97, 11.33, 21.99, 12.0, 22.0, 12.67, 21.99, 13.33, 21.97,
    13.97, 21.93, 14.6, 21.87, 15.21, 21.8, 15.79, 21.72, 16.36, 21.63, 16.9, 21.52, 17.42, 21.4, 17.9, 21.26, 18.36, 21.12, 18.79, 20.97,
    19.19, 20.81, 19.55, 20.63, 19.88, 20.45, 20.16, 20.26, 20.41, 20.07, 20.62, 19.87, 20.78, 19.66, 20.9, 19.44, 20.98, 19.22, 21.0, 19.0,
    21.0, 5.0, 45.0, 3.0, 12.0, 3.02, 12.22, 3.1, 12.44, 3.22, 12.66, 3.38, 12.87, 3.59, 13.07, 3.84, 13.26, 4.12, 13.45, 4.45,
    13.63, 4.81, 13.81, 5.21, 13.97, 5.64, 14.12, 6.1, 14.26, 6.58, 14.4, 7.1, 14.52, 7.64, 14.63, 8.21, 14.72, 8.79, 14.8, 9.4,
    14.87, 10.03, 14.93, 10.67, 14.97, 11.33, 14.99, 12.0, 15.0, 12.67, 14.99, 13.33, 14.97, 13.97, 14.93, 14.6, 14.87, 15.21, 14.8, 15.79,
    14.72, 16.36, 14.63, 16.9, 14.52, 17.42, 14.4, 17.9, 14.26, 18.36, 14.12, 18.79, 13.97, 19.19, 13.81, 19.55, 13.63, 19.88, 13.45, 20.16,
    13.26, 20.41, 13.07, 20.62, 12.87, 20.78, 12.66, 20.9, 12.44, 20.98, 12.22, 21.0, 12.0, 6.0, 2.0, 3.0, 5.0, 3.01, 5.0, 2.0,
    3.0, 12.0, 3.01, 12.0, 2.0, 3.0, 19.0, 3.01, 19.0, 2.0, 8.0, 5.0, 21.0, 5.0, 2.0, 8.0, 12.0, 21.0, 12.0, 2.0,
    8.0, 19.0, 21.0, 19.0, 3.0, 2.0, 4.0, 5.0, 20.0, 5.0, 2.0, 4.0, 12.0, 20.0, 12.0, 2.0, 4.0, 19.0, 20.0, 19.0,
    1.0, 36.0, 10.0, 20.0, 10.07, 20.36, 10.26, 20.67, 10.55, 20.89, 12.55, 21.89, 12.88, 21.99, 13.21, 21.98, 13.53, 21.85, 13.78, 21.63,
    13.94, 21.33, 14.0, 21.0, 14.0, 14.0, 14.03, 13.63, 14.13, 13.28, 14.29, 12.95, 14.52, 12.66, 21.74, 4.67, 21.94, 4.34, 22.0, 3.97,
    21.91, 3.59, 21.69, 3.28, 21.38, 3.07, 21.0, 3.0, 3.0, 3.0, 2.62, 3.07, 2.31, 3.28, 2.09, 3.59, 2.0, 3.97, 2.06, 4.34,
    2.26, 4.67, 9.48, 12.66, 9.71, 12.95, 9.87, 13.28, 9.97, 13.63, 10.0, 14.0, 10.0, 20.0, 1.0, 96.0, 14.7, 6.3, 14.49, 6.63,
    14.42, 7.0, 14.49, 7.37, 14.7, 7.7, 16.3, 9.3, 16.63, 9.51, 17.0, 9.58, 17.37, 9.51, 17.7, 9.3, 20.8, 6.2, 21.18, 6.01,
    21.55, 6.09, 21.79, 6.41, 21.89, 6.86, 21.96, 7.32, 22.0, 7.77, 22.0, 8.22, 21.97, 8.67, 21.9, 9.11, 21.8, 9.55, 21.67, 9.98,
    21.51, 10.39, 21.32, 10.8, 21.09, 11.19, 20.84, 11.56, 20.55, 11.92, 20.24, 12.25, 19.9, 12.57, 19.54, 12.85, 19.16, 13.11, 18.76, 13.33,
    18.35, 13.53, 17.93, 13.69, 17.51, 13.81, 17.07, 13.91, 16.63, 13.97, 16.18, 14.0, 15.73, 14.0, 15.28, 13.96, 14.84, 13.89, 14.4, 13.78,
    13.96, 13.64, 13.53, 13.47, 5.62, 21.38, 5.29, 21.65, 4.92, 21.84, 4.53, 21.96, 4.12, 22.0, 3.72, 21.96, 3.32, 21.84, 2.95, 21.65,
    2.62, 21.38, 2.35, 21.05, 2.16, 20.68, 2.04, 20.28, 2.0, 19.88, 2.04, 19.47, 2.16, 19.08, 2.35, 18.71, 2.62, 18.38, 10.53, 10.47,
    10.36, 10.04, 10.22, 9.6, 10.11, 9.16, 10.04, 8.72, 10.0, 8.27, 10.0, 7.82, 10.03, 7.37, 10.09, 6.93, 10.19, 6.49, 10.32, 6.07,
    10.48, 5.65, 10.67, 5.24, 10.89, 4.84, 11.15, 4.46, 11.44, 4.1, 11.75, 3.76, 12.09, 3.45, 12.44, 3.16, 12.81, 2.91, 13.2, 2.68,
    13.61, 2.49, 14.02, 2.33, 14.45, 2.2, 14.89, 2.1, 15.33, 2.03, 15.78, 2.0, 16.23, 2.0, 16.69, 2.04, 17.14, 2.11, 17.59, 2.21,
    17.91, 2.45, 17.99, 2.82, 17.81, 3.2, 14.7, 6.3, 4.0, 37.0, 11.0, 21.73, 11.39, 21.9, 11.79, 21.99, 12.21, 21.99, 12.61, 21.9,
    13.0, 21.73, 20.0, 17.73, 20.34, 17.48, 20.62, 17.17, 20.83, 16.82, 20.96, 16.42, 21.0, 16.0, 21.0, 8.0, 20.96, 7.58, 20.83, 7.18,
    20.62, 6.83, 20.34, 6.52, 20.0, 6.27, 13.0, 2.27, 12.61, 2.1, 12.21, 2.01, 11.79, 2.01, 11.39, 2.1, 11.0, 2.27, 4.0, 6.27,
    3.66, 6.52, 3.38, 6.83, 3.17, 7.18, 3.04, 7.58, 3.0, 8.0, 3.0, 16.0, 3.04, 16.42, 3.17, 16.82, 3.38, 17.17, 3.66, 17.48,
    4.0, 17.73, 11.0, 21.73, 2.0, 12.0, 22.0, 12.0, 12.0, 3.0, 3.29, 7.0, 12.0, 12.0, 20.71, 7.0, 2.0, 7.5, 4.27, 16.5,
    9.42, 3.0, 25.0, 12.83, 2.18, 12.42, 2.05, 12.0, 2.0, 11.58, 2.05, 11.17, 2.18, 2.6, 6.08, 2.29, 6.3, 2.08, 6.62, 2.0,
    7.0, 2.08, 7.37, 2.29, 7.69, 2.6, 7.91, 11.18, 11.82, 11.59, 11.95, 12.01, 12.0, 12.43, 11.95, 12.84, 11.82, 21.42, 7.92, 21.74,
    7.7, 21.94, 7.38, 22.02, 7.0, 21.94, 6.63, 21.74, 6.31, 21.42, 6.09, 12.83, 2.18, 13.0, 2.0, 12.0, 2.07, 12.37, 2.27, 12.69,
    2.58, 12.91, 11.18, 16.82, 11.58, 16.95, 12.0, 17.0, 12.42, 16.95, 12.83, 16.82, 21.41, 12.92, 21.73, 12.7, 21.93, 12.38, 22.0, 12.0,
    13.0, 2.0, 17.0, 2.07, 17.37, 2.27, 17.69, 2.58, 17.91, 11.18, 21.82, 11.58, 21.95, 12.0, 22.0, 12.42, 21.95, 12.83, 21.82, 21.41,
    17.92, 21.73, 17.7, 21.93, 17.38, 22.0, 17.0, 3.0, 37.0, 21.0, 8.0, 20.96, 7.58, 20.83, 7.18, 20.62, 6.83, 20.34, 6.52, 20.0,
    6.27, 13.0, 2.27, 12.61, 2.1, 12.21, 2.01, 11.79, 2.01, 11.39, 2.1, 11.0, 2.27, 4.0, 6.27, 3.66, 6.52, 3.38, 6.83, 3.17,
    7.18, 3.04, 7.58, 3.0, 8.0, 3.0, 16.0, 3.04, 16.42, 3.17, 16.82, 3.38, 17.17, 3.66, 17.48, 4.0, 17.73, 11.0, 21.73, 11.39,
    21.9, 11.79, 21.99, 12.21, 21.99, 12.61, 21.9, 13.0, 21.73, 20.0, 17.73, 20.34, 17.48, 20.62, 17.17, 20.83, 16.82, 20.96, 16.42, 21.0,
    16.0, 21.0, 8.0, 3.0, 3.3, 7.0, 12.0, 12.0, 20.7, 7.0, 2.0, 12.0, 22.0, 12.0, 12.0, 1.0, 34.0, 5.0, 3.0, 19.0,
    3.0, 19.46, 3.05, 19.88, 3.2, 20.25, 3.44, 20.56, 3.75, 20.8, 4.12, 20.95, 4.54, 21.0, 5.0, 21.0, 19.0, 20.95, 19.46, 20.8,
    19.88, 20.56, 20.25, 20.25, 20.56, 19.88, 20.8, 19.46, 20.95, 19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44,
    20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.0, 5.0, 3.05, 4.54, 3.2, 4.12, 3.44, 3.75, 3.75, 3.44, 4.12, 3.2, 4.54,
    3.05, 5.0, 3.0, 5.0, 3.0, 1.0, 98.0, 22.0, 12.0, 21.98, 12.68, 21.91, 13.36, 21.8, 14.02, 21.64, 14.66, 21.45, 15.28, 21.21,
    15.89, 20.94, 16.48, 20.63, 17.05, 20.29, 17.59, 19.92, 18.11, 19.51, 18.6, 19.07, 19.07, 18.6, 19.51, 18.11, 19.92, 17.59, 20.29, 17.05,
    20.63, 16.48, 20.94, 15.89, 21.21, 15.28, 21.45, 14.66, 21.64, 14.02, 21.8, 13.36, 21.91, 12.68, 21.98, 12.0, 22.0, 11.32, 21.98, 10.64,
    21.91, 9.98, 21.8, 9.34, 21.64, 8.72, 21.45, 8.11, 21.21, 7.52, 20.94, 6.95, 20.63, 6.41, 20.29, 5.89, 19.92, 5.4, 19.51, 4.93,
    19.07, 4.49, 18.6, 4.08, 18.11, 3.71, 17.59, 3.37, 17.05, 3.06, 16.48, 2.79, 15.89, 2.55, 15.28, 2.36, 14.66, 2.2, 14.02, 2.09,
    13.36, 2.02, 12.68, 2.0, 12.0, 2.02, 11.32, 2.09, 10.64, 2.2, 9.98, 2.36, 9.34, 2.55, 8.72, 2.79, 8.11, 3.06, 7.52, 3.37,
    6.95, 3.71, 6.41, 4.08, 5.89, 4.49, 5.4, 4.93, 4.93, 5.4, 4.49, 5.89, 4.08, 6.41, 3.71, 6.95, 3.37, 7.52, 3.06, 8.11,
    2.79, 8.72, 2.55, 9.34, 2.36, 9.98, 2.2, 10.64, 2.09, 11.32, 2.02, 12.0, 2.0, 12.68, 2.02, 13.36, 2.09, 14.02, 2.2, 14.66,
    2.36, 15.28, 2.55, 15.89, 2.79, 16.48, 3.06, 17.05, 3.37, 17.59, 3.71, 18.11, 4.08, 18.6, 4.49, 19.07, 4.93, 19.51, 5.4, 19.92,
    5.89, 20.29, 6.41, 20.63, 6.95, 20.94, 7.52, 21.21, 8.11, 21.45, 8.72, 21.64, 9.34, 21.8, 9.98, 21.91, 10.64, 21.98, 11.32, 22.0,
    12.0, 22.0, 12.0, 4.0, 3.0, 15.0, 3.0, 21.0, 3.0, 21.0, 9.0, 2.0, 21.0, 3.0, 14.0, 10.0, 2.0, 3.0, 21.0, 10.0,
    14.0, 3.0, 9.0, 21.0, 3.0, 21.0, 3.0, 15.0, 4.0, 2.0, 14.0, 10.0, 21.0, 3.0, 3.0, 20.0, 10.0, 14.0, 10.0, 14.0,
    4.0, 2.0, 3.0, 21.0, 10.0, 14.0, 3.0, 4.0, 14.0, 10.0, 14.0, 10.0, 20.0, 2.0, 2.0, 12.0, 2.0, 12.0, 12.0, 73.0,
    18.4, 6.6, 18.82, 7.05, 19.2, 7.52, 19.55, 8.01, 19.86, 8.52, 20.14, 9.04, 20.37, 9.57, 20.58, 10.12, 20.74, 10.67, 20.87, 11.24,
    20.96, 11.81, 21.02, 12.38, 21.04, 12.95, 21.02, 13.53, 20.96, 14.1, 20.87, 14.67, 20.74, 15.23, 20.58, 15.79, 20.38, 16.34, 20.14, 16.87,
    19.87, 17.39, 19.56, 17.9, 19.21, 18.39, 18.83, 18.86, 18.41, 19.31, 17.96, 19.73, 17.49, 20.12, 17.0, 20.47, 16.5, 20.78, 15.98, 21.06,
    15.44, 21.3, 14.9, 21.5, 14.34, 21.66, 13.78, 21.79, 13.21, 21.89, 12.64, 21.94, 12.06, 21.96, 11.49, 21.95, 10.92, 21.89, 10.35, 21.8,
    9.78, 21.68, 9.23, 21.52, 8.68, 21.32, 8.14, 21.08, 7.62, 20.81, 7.11, 20.5, 6.62, 20.16, 6.15, 19.77, 5.7, 19.36, 5.28, 18.91,
    4.89, 18.44, 4.54, 17.95, 4.23, 17.44, 3.95, 16.92, 3.71, 16.39, 3.51, 15.84, 3.34, 15.29, 3.21, 14.73, 3.12, 14.16, 3.06, 13.59,
    3.04, 13.01, 3.05, 12.44, 3.1, 11.86, 3.19, 11.29, 3.32, 10.73, 3.48, 10.17, 3.67, 9.63, 3.91, 9.09, 4.18, 8.57, 4.49, 8.06,
    4.83, 7.57, 5.21, 7.09, 5.63, 6.64, 1.0, 37.0, 17.0, 3.0, 17.46, 3.05, 17.88, 3.2, 18.25, 3.44, 18.56, 3.75, 18.8, 4.12,
    18.95, 4.54, 19.0, 5.0, 19.0, 20.0, 18.94, 20.34, 18.77, 20.64, 18.5, 20.86, 18.17, 20.98, 17.83, 20.98, 17.5, 20.87, 12.99, 18.29,
    12.61, 18.12, 12.21, 18.04, 11.79, 18.04, 11.39, 18.12, 11.01, 18.29, 6.5, 20.87, 6.17, 20.98, 5.83, 20.98, 5.5, 20.86, 5.23, 20.64,
    5.06, 20.34, 5.0, 20.0, 5.0, 5.0, 5.05, 4.54, 5.2, 4.12, 5.44, 3.75, 5.75, 3.44, 6.12, 3.2, 6.54, 3.05, 7.0, 3.0,
    17.0, 3.0, 2.0, 39.0, 12.59, 2.59, 12.28, 2.34, 11.94, 2.15, 11.56, 2.04, 11.17, 2.0, 4.0, 2.0, 3.54, 2.05, 3.12, 2.2,
    2.75, 2.44, 2.44, 2.75, 2.2, 3.12, 2.05, 3.54, 2.0, 4.0, 2.0, 11.17, 2.04, 11.56, 2.15, 11.94, 2.34, 12.28, 2.59, 12.59,
    11.29, 21.29, 11.62, 21.57, 11.99, 21.78, 12.39, 21.92, 12.79, 21.99, 13.21, 21.99, 13.61, 21.92, 14.01, 21.78, 14.38, 21.57, 14.71, 21.29,
    21.29, 14.71, 21.57, 14.38, 21.78, 14.01, 21.92, 13.61, 21.99, 13.21, 21.99, 12.79, 21.92, 12.39, 21.78, 11.99, 21.57, 11.62, 21.29, 11.29,
    12.59, 2.59, -14.0, 8.0, 7.5, 7.93, 7.75, 7.75, 7.93, 7.5, 8.0, 7.25, 7.93, 7.07, 7.75, 7.0, 7.5, 7.07, 7.25, 7.25,
    7.07, 7.5, 7.0, 7.75, 7.07, 7.93, 7.25, 8.0, 7.5, 8.0, 7.5, 2.0, 8.0, 22.0, 7.0, 13.01, 12.73, 12.62, 12.9, 12.21,
    12.99, 11.8, 12.99, 11.39, 12.9, 11.0, 12.73, 2.0, 7.0, 34.0, 4.0, 4.0, 20.0, 4.0, 20.46, 4.05, 20.88, 4.2, 21.25, 4.44,
    21.56, 4.75, 21.8, 5.12, 21.95, 5.54, 22.0, 6.0, 22.0, 18.0, 21.95, 18.46, 21.8, 18.88, 21.56, 19.25, 21.25, 19.56, 20.88, 19.8,
    20.46, 19.95, 20.0, 20.0, 4.0, 20.0, 3.54, 19.95, 3.12, 19.8, 2.75, 19.56, 2.44, 19.25, 2.2, 18.88, 2.05, 18.46, 2.0, 18.0,
    2.0, 6.0, 2.05, 5.54, 2.2, 5.12, 2.44, 4.75, 2.75, 4.44, 3.12, 4.2, 3.54, 4.05, 4.0, 4.0, 4.0, 4.0, 1.0, 37.0,
    22.0, 17.0, 21.95, 17.46, 21.8, 17.88, 21.56, 18.25, 21.25, 18.56, 20.88, 18.8, 20.46, 18.95, 20.0, 19.0, 6.83, 19.0, 6.44, 19.04,
    6.06, 19.15, 5.72, 19.34, 5.41, 19.59, 3.21, 21.79, 2.98, 21.94, 2.71, 22.0, 2.44, 21.94, 2.21, 21.79, 2.05, 21.56, 2.0, 21.29,
    2.0, 5.0, 2.05, 4.54, 2.2, 4.12, 2.44, 3.75, 2.75, 3.44, 3.12, 3.2, 3.54, 3.05, 4.0, 3.0, 20.0, 3.0, 20.46, 3.05,
    20.88, 3.2, 21.25, 3.44, 21.56, 3.75, 21.8, 4.12, 21.95, 4.54, 22.0, 5.0, 22.0, 17.0, 3.0, 3.0, 18.0, 8.0, 22.0, 12.0,
    18.0, 16.0, 2.0, 2.0, 12.0, 22.0, 12.0, 3.0, 6.0, 8.0, 2.0, 12.0, 6.0, 16.0, 3.0, 21.0, 12.0, 9.0, 3.59, 17.41,
    3.34, 17.72, 3.15, 18.06, 3.04, 18.44, 3.0, 18.83, 3.0, 20.17, 2.96, 20.56, 2.85, 20.94, 2.66, 21.28, 2.41, 21.59, 2.72, 21.34,
    3.06, 21.15, 3.44, 21.04, 3.83, 21.0, 5.17, 21.0, 5.56, 20.96, 5.94, 20.85, 6.28, 20.66, 6.59, 20.41, 15.0, 12.0, 53.0, 18.0,
    9.0, 18.4, 9.4, 18.67, 9.73, 18.86, 10.1, 18.98, 10.49, 19.02, 10.9, 18.98, 11.3, 18.86, 11.7, 18.67, 12.07, 18.4, 12.4, 18.07,
    12.67, 17.7, 12.86, 17.3, 12.98, 16.9, 13.02, 16.49, 12.98, 16.1, 12.86, 15.73, 12.67, 15.4, 12.4, 11.6, 8.6, 11.33, 8.27, 11.14,
    7.9, 11.02, 7.51, 10.98, 7.1, 11.02, 6.7, 11.14, 6.3, 11.33, 5.93, 11.6, 5.6, 11.93, 5.33, 12.3, 5.14, 12.7, 5.02, 13.1,
    4.98, 13.51, 5.02, 13.9, 5.14, 14.27, 5.33, 14.6, 5.6, 15.0, 6.0, 18.4, 2.6, 18.75, 2.32, 19.14, 2.12, 19.57, 2.01, 20.01,
    1.98, 20.45, 2.05, 20.87, 2.21, 21.24, 2.45, 21.55, 2.76, 21.79, 3.13, 21.95, 3.55, 22.02, 3.99, 21.99, 4.43, 21.88, 4.86, 21.68,
    5.25, 21.4, 5.6, 18.0, 9.0, 2.0, 2.0, 22.0, 2.41, 21.59, 4.0, 2.0, 12.0, 3.0, 12.0, 21.0, 34.0, 5.0, 3.0, 19.0,
    3.0, 19.46, 3.05, 19.88, 3.2, 20.25, 3.44, 20.56, 3.75, 20.8, 4.12, 20.95, 4.54, 21.0, 5.0, 21.0, 19.0, 20.95, 19.46, 20.8,
    19.88, 20.56, 20.25, 20.25, 20.56, 19.88, 20.8, 19.46, 20.95, 19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44,
    20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.0, 5.0, 3.05, 4.54, 3.2, 4.12, 3.44, 3.75, 3.75, 3.44, 4.12, 3.2, 4.54,
    3.05, 5.0, 3.0, 5.0, 3.0, 2.0, 3.0, 9.0, 21.0, 9.0, 2.0, 3.0, 15.0, 21.0, 15.0, 2.0, 10.0, 3.0, 3.0, 3.0,
    19.0, 3.05, 19.46, 3.2, 19.88, 3.44, 20.25, 3.75, 20.56, 4.12, 20.8, 4.54, 20.95, 5.0, 21.0, 21.0, 21.0, 4.0, 19.0, 9.0,
    14.0, 14.0, 10.0, 10.0, 7.0, 13.0, 2.0, 66.0, 7.0, 16.3, 7.46, 16.27, 7.91, 16.19, 8.35, 16.06, 8.75, 15.89, 9.14, 15.67,
    9.5, 15.41, 9.82, 15.11, 10.12, 14.78, 10.37, 14.41, 10.59, 14.02, 10.77, 13.61, 10.89, 13.17, 10.97, 12.72, 11.0, 12.25, 10.97, 11.82,
    10.89, 11.39, 10.76, 10.98, 10.57, 10.57, 10.33, 10.17, 10.04, 9.79, 9.69, 9.42, 9.29, 9.06, 8.96, 8.77, 8.64, 8.45, 8.35, 8.11,
    8.07, 7.75, 7.83, 7.37, 7.6, 6.98, 7.41, 6.58, 7.24, 6.16, 7.1, 5.73, 7.0, 5.3, 6.9, 5.73, 6.76, 6.16, 6.6, 6.58,
    6.4, 6.99, 6.18, 7.38, 5.93, 7.76, 5.66, 8.12, 5.36, 8.45, 5.05, 8.77, 4.71, 9.06, 4.31, 9.41, 3.96, 9.78, 3.66, 10.17,
    3.42, 10.57, 3.24, 10.98, 3.11, 11.4, 3.03, 11.82, 3.0, 12.25, 3.03, 12.72, 3.11, 13.17, 3.23, 13.61, 3.41, 14.02, 3.63, 14.41,
    3.88, 14.78, 4.18, 15.11, 4.5, 15.41, 4.86, 15.67, 5.25, 15.89, 5.65, 16.06, 6.09, 16.19, 6.54, 16.27, 7.0, 16.3, 7.0, 16.3,
    75.0, 12.56, 6.6, 12.81, 6.18, 13.04, 5.76, 13.25, 5.32, 13.44, 4.87, 13.61, 4.42, 13.76, 3.96, 13.89, 3.49, 14.0, 3.02, 14.11,
    3.49, 14.23, 3.95, 14.38, 4.41, 14.55, 4.87, 14.75, 5.31, 14.96, 5.75, 15.19, 6.19, 15.44, 6.61, 15.7, 7.02, 15.99, 7.42, 16.29,
    7.81, 16.6, 8.18, 16.93, 8.54, 17.27, 8.88, 17.63, 9.21, 18.0, 9.52, 18.41, 9.87, 18.8, 10.22, 19.15, 10.59, 19.47, 10.96, 19.76,
    11.34, 20.02, 11.73, 20.25, 12.12, 20.45, 12.52, 20.62, 12.92, 20.76, 13.33, 20.86, 13.75, 20.94, 14.17, 20.98, 14.59, 21.0, 15.02, 20.99,
    15.49, 20.94, 15.95, 20.87, 16.41, 20.76, 16.85, 20.63, 17.29, 20.47, 17.71, 20.29, 18.12, 20.07, 18.52, 19.84, 18.91, 19.57, 19.28, 19.29,
    19.63, 18.98, 19.96, 18.65, 20.27, 18.3, 20.56, 17.93, 20.83, 17.54, 21.08, 17.13, 21.3, 16.71, 21.49, 16.27, 21.66, 15.82, 21.79, 15.38,
    21.9, 14.92, 21.97, 14.47, 22.01, 14.02, 22.03, 13.56, 22.01, 13.12, 21.97, 12.67, 21.9, 12.23, 21.8, 11.8, 21.67, 11.37, 21.51, 10.96,
    21.32, 10.56, 21.11, 10.17, 20.87, 9.79, 20.6, 9.43, 20.31, 9.09, 19.99, 5.0, 49.0, 20.34, 6.48, 20.6, 6.91, 20.85, 7.34, 21.06,
    7.78, 21.26, 8.22, 21.43, 8.68, 21.58, 9.14, 21.71, 9.6, 21.81, 10.07, 21.89, 10.55, 21.95, 11.02, 21.99, 11.5, 22.0, 11.98, 21.99,
    12.46, 21.96, 12.94, 21.9, 13.41, 21.82, 13.89, 21.72, 14.36, 21.59, 14.83, 21.45, 15.29, 21.28, 15.74, 21.08, 16.19, 20.87, 16.63, 20.63,
    17.06, 20.36, 17.48, 20.08, 17.89, 19.78, 18.29, 19.46, 18.66, 19.13, 19.02, 18.78, 19.36, 18.41, 19.67, 18.04, 19.98, 17.65, 20.26, 17.24,
    20.52, 16.83, 20.76, 16.4, 20.98, 15.97, 21.18, 15.53, 21.36, 15.07, 21.52, 14.61, 21.66, 14.15, 21.77, 13.67, 21.86, 13.2, 21.93, 12.71,
    21.98, 12.23, 22.0, 11.74, 22.0, 11.25, 21.97, 10.76, 21.93, 10.27, 21.85, 49.0, 3.66, 17.52, 3.4, 17.09, 3.15, 16.66, 2.94, 16.22,
    2.74, 15.78, 2.57, 15.32, 2.42, 14.86, 2.29, 14.4, 2.19, 13.92, 2.11, 13.45, 2.05, 12.98, 2.01, 12.5, 2.0, 12.02, 2.01, 11.54,
    2.04, 11.06, 2.1, 10.58, 2.18, 10.11, 2.28, 9.64, 2.41, 9.17, 2.56, 8.71, 2.73, 8.26, 2.92, 7.81, 3.14, 7.37, 3.38, 6.93,
    3.64, 6.51, 3.92, 6.1, 4.22, 5.71, 4.54, 5.34, 4.88, 4.98, 5.23, 4.64, 5.59, 4.32, 5.97, 4.02, 6.36, 3.74, 6.76, 3.48,
    7.18, 3.24, 7.6, 3.02, 8.04, 2.82, 8.48, 2.64, 8.93, 2.48, 9.39, 2.35, 9.86, 2.23, 10.33, 2.14, 10.81, 2.07, 11.29, 2.02,
    11.78, 2.0, 12.26, 2.0, 12.76, 2.03, 13.25, 2.08, 13.74, 2.15, 46.0, 15.0, 12.0, 14.97, 12.44, 14.87, 12.87, 14.72, 13.26, 14.52,
    13.63, 14.26, 13.97, 13.97, 14.26, 13.63, 14.52, 13.26, 14.72, 12.87, 14.87, 12.44, 14.97, 12.0, 15.0, 11.56, 14.97, 11.13, 14.87, 10.74,
    14.72, 10.37, 14.52, 10.03, 14.26, 9.74, 13.97, 9.48, 13.63, 9.28, 13.26, 9.13, 12.87, 9.03, 12.44, 9.0, 12.0, 9.03, 11.56, 9.13,
    11.13, 9.28, 10.74, 9.48, 10.37, 9.74, 10.03, 10.03, 9.74, 10.37, 9.48, 10.74, 9.28, 11.13, 9.13, 11.56, 9.03, 12.0, 9.0, 12.44,
    9.03, 12.87, 9.13, 13.26, 9.28, 13.63, 9.48, 13.97, 9.74, 14.26, 10.03, 14.52, 10.37, 14.72, 10.74, 14.87, 11.13, 14.97, 11.56, 15.0,
    12.0, 15.0, 12.0, 30.0, 21.0, 5.0, 20.95, 5.46, 20.8, 5.88, 20.56, 6.25, 20.25, 6.56, 19.88, 6.8, 19.46, 6.95, 19.0, 7.0,
    18.54, 6.95, 18.12, 6.8, 17.75, 6.56, 17.44, 6.25, 17.2, 5.88, 17.05, 5.46, 17.0, 5.0, 17.05, 4.54, 17.2, 4.12, 17.44, 3.75,
    17.75, 3.44, 18.12, 3.2, 18.54, 3.05, 19.0, 3.0, 19.46, 3.05, 19.88, 3.2, 20.25, 3.44, 20.56, 3.75, 20.8, 4.12, 20.95, 4.54,
    21.0, 5.0, 21.0, 5.0, 30.0, 7.0, 19.0, 6.95, 19.46, 6.8, 19.88, 6.56, 20.25, 6.25, 20.56, 5.88, 20.8, 5.46, 20.95, 5.0,
    21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44, 20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.05, 18.54, 3.2, 18.12, 3.44,
    17.75, 3.75, 17.44, 4.12, 17.2, 4.54, 17.05, 5.0, 17.0, 5.46, 17.05, 5.88, 17.2, 6.25, 17.44, 6.56, 17.75, 6.8, 18.12, 6.95,
    18.54, 7.0, 19.0, 7.0, 19.0, 1.0, 30.0, 22.0, 12.0, 19.52, 12.0, 19.08, 12.05, 18.67, 12.19, 18.31, 12.41, 18.0, 12.7, 17.75,
    13.05, 17.59, 13.46, 15.24, 21.82, 15.19, 21.91, 15.1, 21.98, 15.0, 22.0, 14.9, 21.98, 14.81, 21.91, 14.76, 21.82, 9.24, 2.18, 9.19,
    2.09, 9.1, 2.02, 9.0, 2.0, 8.9, 2.02, 8.81, 2.09, 8.76, 2.18, 6.41, 10.54, 6.25, 10.95, 6.0, 11.3, 5.69, 11.59, 5.33,
    11.81, 4.92, 11.95, 4.49, 12.0, 2.0, 12.0, 3.0, 22.0, 8.3, 10.0, 8.05, 9.97, 7.82, 9.85, 7.66, 9.65, 7.57, 9.41, 7.58,
    9.16, 7.68, 8.92, 11.4, 3.0, 11.55, 2.81, 11.75, 2.69, 11.99, 2.64, 12.22, 2.67, 12.43, 2.78, 12.6, 2.96, 16.3, 8.9, 16.4,
    9.13, 16.42, 9.38, 16.35, 9.62, 16.19, 9.82, 15.98, 9.95, 15.73, 10.0, 8.3, 10.0, 22.0, 4.0, 14.0, 9.0, 14.0, 9.39, 14.08,
    9.71, 14.29, 9.92, 14.61, 10.0, 15.0, 10.0, 20.0, 9.92, 20.39, 9.71, 20.71, 9.39, 20.92, 9.0, 21.0, 4.0, 21.0, 3.61, 20.92,
    3.29, 20.71, 3.08, 20.39, 3.0, 20.0, 3.0, 15.0, 3.08, 14.61, 3.29, 14.29, 3.61, 14.08, 4.0, 14.0, 4.0, 14.0, 54.0, 21.0,
    17.5, 20.97, 17.94, 20.89, 18.36, 20.76, 18.77, 20.59, 19.15, 20.37, 19.5, 20.12, 19.82, 19.82, 20.12, 19.5, 20.37, 19.15, 20.59, 18.77,
    20.76, 18.36, 20.89, 17.94, 20.97, 17.5, 21.0, 17.06, 20.97, 16.64, 20.89, 16.23, 20.76, 15.85, 20.59, 15.5, 20.37, 15.18, 20.12, 14.88,
    19.82, 14.63, 19.5, 14.41, 19.15, 14.24, 18.77, 14.11, 18.36, 14.03, 17.94, 14.0, 17.5, 14.03, 17.06, 14.11, 16.64, 14.24, 16.23, 14.41,
    15.85, 14.63, 15.5, 14.88, 15.18, 15.18, 14.88, 15.5, 14.63, 15.85, 14.41, 16.23, 14.24, 16.64, 14.11, 17.06, 14.03, 17.5, 14.0, 17.94,
    14.03, 18.36, 14.11, 18.77, 14.24, 19.15, 14.41, 19.5, 14.63, 19.82, 14.88, 20.12, 15.18, 20.37, 15.5, 20.59, 15.85, 20.76, 16.23, 20.89,
    16.64, 20.97, 17.06, 21.0, 17.5, 21.0, 17.5, 3.0, 34.0, 5.0, 3.0, 19.0, 3.0, 19.46, 3.05, 19.88, 3.2, 20.25, 3.44, 20.56,
    3.75, 20.8, 4.12, 20.95, 4.54, 21.0, 5.0, 21.0, 19.0, 20.95, 19.46, 20.8, 19.88, 20.56, 20.25, 20.25, 20.56, 19.88, 20.8, 19.46,
    20.95, 19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44, 20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.0,
    5.0, 3.05, 4.54, 3.2, 4.12, 3.44, 3.75, 3.75, 3.44, 4.12, 3.2, 4.54, 3.05, 5.0, 3.0, 5.0, 3.0, 2.0, 21.0, 9.0,
    3.0, 9.0, 2.0, 21.0, 15.0, 3.0, 15.0, 2.0, 46.0, 18.0, 12.0, 17.97, 12.44, 17.87, 12.87, 17.72, 13.26, 17.52, 13.63, 17.26,
    13.97, 16.97, 14.26, 16.63, 14.52, 16.26, 14.72, 15.87, 14.87, 15.44, 14.97, 15.0, 15.0, 14.56, 14.97, 14.13, 14.87, 13.74, 14.72, 13.37,
    14.52, 13.03, 14.26, 12.74, 13.97, 12.48, 13.63, 12.28, 13.26, 12.13, 12.87, 12.03, 12.44, 12.0, 12.0, 12.03, 11.56, 12.13, 11.13, 12.28,
    10.74, 12.48, 10.37, 12.74, 10.03, 13.03, 9.74, 13.37, 9.48, 13.74, 9.28, 14.13, 9.13, 14.56, 9.03, 15.0, 9.0, 15.44, 9.03, 15.87,
    9.13, 16.26, 9.28, 16.63, 9.48, 16.97, 9.74, 17.26, 10.03, 17.52, 10.37, 17.72, 10.74, 17.87, 11.13, 17.97, 11.56, 18.0, 12.0, 18.0,
    12.0, 102.0, 9.0, 5.0, 15.0, 5.0, 15.48, 5.02, 15.95, 5.06, 16.41, 5.14, 16.86, 5.25, 17.3, 5.39, 17.73, 5.55, 18.14, 5.74,
    18.53, 5.96, 18.91, 6.2, 19.28, 6.46, 19.62, 6.74, 19.95, 7.05, 20.26, 7.38, 20.54, 7.72, 20.8, 8.09, 21.04, 8.47, 21.26, 8.86,
    21.45, 9.27, 21.61, 9.7, 21.75, 10.14, 21.86, 10.59, 21.94, 11.05, 21.98, 11.52, 22.0, 12.0, 22.0, 12.0, 21.98, 12.48, 21.94, 12.95,
    21.86, 13.41, 21.75, 13.86, 21.61, 14.3, 21.45, 14.73, 21.26, 15.14, 21.04, 15.53, 20.8, 15.91, 20.54, 16.28, 20.26, 16.62, 19.95, 16.95,
    19.62, 17.26, 19.28, 17.54, 18.91, 17.8, 18.53, 18.04, 18.14, 18.26, 17.73, 18.45, 17.3, 18.61, 16.86, 18.75, 16.41, 18.86, 15.95, 18.94,
    15.48, 18.98, 15.0, 19.0, 9.0, 19.0, 8.52, 18.98, 8.05, 18.94, 7.59, 18.86, 7.14, 18.75, 6.7, 18.61, 6.27, 18.45, 5.86, 18.26,
    5.47, 18.04, 5.09, 17.8, 4.72, 17.54, 4.38, 17.26, 4.05, 16.95, 3.74, 16.62, 3.46, 16.28, 3.2, 15.91, 2.96, 15.53, 2.74, 15.14,
    2.55, 14.73, 2.39, 14.3, 2.25, 13.86, 2.14, 13.41, 2.06, 12.95, 2.02, 12.48, 2.0, 12.0, 2.0, 12.0, 2.02, 11.52, 2.06, 11.05,
    2.14, 10.59, 2.25, 10.14, 2.39, 9.7, 2.55, 9.27, 2.74, 8.86, 2.96, 8.47, 3.2, 8.09, 3.46, 7.72, 3.74, 7.38, 4.05, 7.05,
    4.38, 6.74, 4.72, 6.46, 5.09, 6.2, 5.47, 5.96, 5.86, 5.74, 6.27, 5.55, 6.7, 5.39, 7.14, 5.25, 7.59, 5.14, 8.05, 5.06,
    8.52, 5.02, 9.0, 5.0, 9.0, 5.0, 2.0, 34.0, 5.0, 3.0, 19.0, 3.0, 19.46, 3.05, 19.88, 3.2, 20.25, 3.44, 20.56, 3.75,
    20.8, 4.12, 20.95, 4.54, 21.0, 5.0, 21.0, 19.0, 20.95, 19.46, 20.8, 19.88, 20.56, 20.25, 20.25, 20.56, 19.88, 20.8, 19.46, 20.95,
    19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44, 20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.0, 5.0,
    3.05, 4.54, 3.2, 4.12, 3.44, 3.75, 3.75, 3.44, 4.12, 3.2, 4.54, 3.05, 5.0, 3.0, 5.0, 3.0, 3.0, 16.0, 9.0, 10.5,
    14.5, 8.0, 12.0, 5.0, 2.0, 13.0, 5.0, 21.0, 5.0, 2.0, 13.0, 12.0, 21.0, 12.0, 2.0, 13.0, 19.0, 21.0, 19.0, 3.0,
    3.0, 17.0, 5.0, 19.0, 9.0, 15.0, 3.0, 3.0, 7.0, 5.0, 9.0, 9.0, 5.0, 9.0, 2.0, 10.0, 8.0, 14.0, 8.0, 2.0,
    12.0, 21.0, 12.0, 12.0, 2.0, 12.0, 8.0, 12.0, 3.0, 2.0, 17.0, 16.0, 21.0, 16.0, 2.0, 19.0, 12.0, 19.0, 3.0, 2.0,
    19.0, 21.0, 19.0, 16.0, 2.0, 3.0, 14.0, 7.0, 14.0, 2.0, 5.0, 10.0, 5.0, 3.0, 2.0, 5.0, 21.0, 5.0, 14.0, 3.0,
    34.0, 5.0, 3.0, 19.0, 3.0, 19.46, 3.05, 19.88, 3.2, 20.25, 3.44, 20.56, 3.75, 20.8, 4.12, 20.95, 4.54, 21.0, 5.0, 21.0,
    19.0, 20.95, 19.46, 20.8, 19.88, 20.56, 20.25, 20.25, 20.56, 19.88, 20.8, 19.46, 20.95, 19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12,
    20.8, 3.75, 20.56, 3.44, 20.25, 3.2, 19.88, 3.05, 19.46, 3.0, 19.0, 3.0, 5.0, 3.05, 4.54, 3.2, 4.12, 3.44, 3.75, 3.75,
    3.44, 4.12, 3.2, 4.54, 3.05, 5.0, 3.0, 5.0, 3.0, 2.0, 9.0, 3.0, 9.0, 21.0, 2.0, 15.0, 3.0, 15.0, 21.0, 4.0,
    2.0, 4.0, 9.0, 20.0, 9.0, 2.0, 4.0, 15.0, 20.0, 15.0, 2.0, 10.0, 3.0, 8.0, 21.0, 2.0, 16.0, 3.0, 14.0, 21.0,
    5.0, 35.0, 6.0, 22.0, 5.54, 21.95, 5.12, 21.8, 4.75, 21.56, 4.44, 21.25, 4.2, 20.88, 4.05, 20.46, 4.0, 20.0, 4.0, 4.0,
    4.05, 3.54, 4.2, 3.12, 4.44, 2.75, 4.75, 2.44, 5.12, 2.2, 5.54, 2.05, 6.0, 2.0, 14.0, 2.0, 14.47, 2.05, 14.92, 2.18,
    15.34, 2.41, 15.7, 2.71, 19.29, 6.29, 19.59, 6.66, 19.82, 7.08, 19.95, 7.53, 20.0, 8.0, 20.0, 20.0, 19.95, 20.46, 19.8, 20.88,
    19.56, 21.25, 19.25, 21.56, 18.88, 21.8, 18.46, 21.95, 18.0, 22.0, 6.0, 22.0, 7.0, 14.0, 2.0, 14.0, 7.0, 14.08, 7.39, 14.29,
    7.71, 14.61, 7.92, 15.0, 8.0, 20.0, 8.0, 2.0, 10.0, 9.0, 8.0, 9.0, 2.0, 16.0, 13.0, 8.0, 13.0, 2.0, 16.0, 17.0,
    8.0, 17.0, 2.0, 3.0, 7.0, 15.0, 12.0, 20.0, 17.0, 15.0, 3.0, 7.0, 9.0, 12.0, 4.0, 17.0, 9.0, 5.0, 2.0, 14.0,
    4.1, 12.0, 6.0, 2.0, 5.1, 8.0, 2.2, 7.2, 2.0, 6.0, 12.0, 4.1, 14.0, 2.0, 7.2, 2.2, 8.0, 5.1, 26.0, 9.04,
    9.69, 9.0, 9.5, 9.03, 9.31, 9.14, 9.14, 9.31, 9.03, 9.5, 9.0, 9.69, 9.04, 20.69, 13.54, 20.86, 13.66, 20.97, 13.83, 21.0,
    14.04, 20.94, 14.24, 20.81, 14.4, 20.62, 14.48, 16.27, 15.53, 15.93, 15.68, 15.68, 15.93, 15.53, 16.27, 14.49, 20.62, 14.4, 20.81, 14.24,
    20.94, 14.04, 21.0, 13.83, 20.97, 13.65, 20.86, 13.54, 20.69, 9.04, 9.69, 2.0, 34.0, 5.0, 3.0, 19.0, 3.0, 19.46, 3.05, 19.88,
    3.2, 20.25, 3.44, 20.56, 3.75, 20.8, 4.12, 20.95, 4.54, 21.0, 5.0, 21.0, 19.0, 20.95, 19.46, 20.8, 19.88, 20.56, 20.25, 20.25,
    20.56, 19.88, 20.8, 19.46, 20.95, 19.0, 21.0, 5.0, 21.0, 4.54, 20.95, 4.12, 20.8, 3.75, 20.56, 3.44, 20.25, 3.2, 19.88, 3.05,
    19.46, 3.0, 19.0, 3.0, 5.0, 3.05, 4.54, 3.2, 4.12, 3.44, 3.75, 3.75, 3.44, 4.12, 3.2, 4.54, 3.05, 5.0, 3.0, 5.0,
    3.0, 2.0, 3.0, 9.0, 21.0, 9.0, 5.0, 2.0, 8.0, 5.0, 21.0, 5.0, 2.0, 13.0, 12.0, 21.0, 12.0, 2.0, 13.0, 19.0,
    21.0, 19.0, 9.0, 3.0, 10.0, 3.05, 10.46, 3.2, 10.88, 3.44, 11.25, 3.75, 11.56, 4.12, 11.8, 4.54, 11.95, 5.0, 12.0, 8.0,
    12.0, 10.0, 3.0, 5.0, 3.0, 17.0, 3.05, 17.46, 3.2, 17.88, 3.44, 18.25, 3.75, 18.56, 4.12, 18.8, 4.54, 18.95, 5.0, 19.0,
    8.0, 19.0, 5.0, 17.0, 12.0, 20.0, 11.0, 20.0, 10.54, 19.95, 10.12, 19.8, 9.75, 19.56, 9.44, 19.25, 9.2, 18.88, 9.05, 18.46,
    9.0, 18.0, 8.95, 18.46, 8.8, 18.88, 8.56, 19.25, 8.25, 19.56, 7.88, 19.8, 7.46, 19.95, 7.0, 20.0, 6.0, 20.0, 18.0, 13.0,
    8.0, 20.0, 8.0, 20.46, 8.05, 20.88, 8.2, 21.25, 8.44, 21.56, 8.75, 21.8, 9.12, 21.95, 9.54, 22.0, 10.0, 22.0, 14.0, 21.95,
    14.46, 21.8, 14.88, 21.56, 15.25, 21.25, 15.56, 20.88, 15.8, 20.46, 15.95, 20.0, 16.0, 13.0, 16.0, 18.0, 5.0, 16.0, 4.0, 16.0,
    3.54, 15.95, 3.12, 15.8, 2.75, 15.56, 2.44, 15.25, 2.2, 14.88, 2.05, 14.46, 2.0, 14.0, 2.0, 10.0, 2.05, 9.54, 2.2, 9.12,
    2.44, 8.75, 2.75, 8.44, 3.12, 8.2, 3.54, 8.05, 4.0, 8.0, 5.0, 8.0, 17.0, 6.0, 4.0, 7.0, 4.0, 7.46, 4.05, 7.88,
    4.2, 8.25, 4.44, 8.56, 4.75, 8.8, 5.12, 8.95, 5.54, 9.0, 6.0, 9.05, 5.54, 9.2, 5.12, 9.44, 4.75, 9.75, 4.44, 10.12,
    4.2, 10.54, 4.05, 11.0, 4.0, 12.0, 4.0, 2.0, 9.0, 6.0, 9.0, 18.0, 2.0, 98.0, 22.0, 12.0, 21.98, 12.68, 21.91, 13.36,
    21.8, 14.02, 21.64, 14.66, 21.45, 15.28, 21.21, 15.89, 20.94, 16.48, 20.63, 17.05, 20.29, 17.59, 19.92, 18.11, 19.51, 18.6, 19.07, 19.07,
    18.6, 19.51, 18.11, 19.92, 17.59, 20.29, 17.05, 20.63, 16.48, 20.94, 15.89, 21.21, 15.28, 21.45, 14.66, 21.64, 14.02, 21.8, 13.36, 21.91,
    12.68, 21.98, 12.0, 22.0, 11.32, 21.98, 10.64, 21.91, 9.98, 21.8, 9.34, 21.64, 8.72, 21.45, 8.11, 21.21, 7.52, 20.94, 6.95, 20.63,
    6.41, 20.29, 5.89, 19.92, 5.4, 19.51, 4.93, 19.07, 4.49, 18.6, 4.08, 18.11, 3.71, 17.59, 3.37, 17.05, 3.06, 16.48, 2.79, 15.89,
    2.55, 15.28, 2.36, 14.66, 2.2, 14.02, 2.09, 13.36, 2.02, 12.68, 2.0, 12.0, 2.02, 11.32, 2.09, 10.64, 2.2, 9.98, 2.36, 9.34,
    2.55, 8.72, 2.79, 8.11, 3.06, 7.52, 3.37, 6.95, 3.71, 6.41, 4.08, 5.89, 4.49, 5.4, 4.93, 4.93, 5.4, 4.49, 5.89, 4.08,
    6.41, 3.71, 6.95, 3.37, 7.52, 3.06, 8.11, 2.79, 8.72, 2.55, 9.34, 2.36, 9.98, 2.2, 10.64, 2.09, 11.32, 2.02, 12.0, 2.0,
    12.68, 2.02, 13.36, 2.09, 14.02, 2.2, 14.66, 2.36, 15.28, 2.55, 15.89, 2.79, 16.48, 3.06, 17.05, 3.37, 17.59, 3.71, 18.11, 4.08,
    18.6, 4.49, 19.07, 4.93, 19.51, 5.4, 19.92, 5.89, 20.29, 6.41, 20.63, 6.95, 20.94, 7.52, 21.21, 8.11, 21.45, 8.72, 21.64, 9.34,
    21.8, 9.98, 21.91, 10.64, 21.98, 11.32, 22.0, 12.0, 22.0, 12.0, 3.0, 16.0, 9.0, 10.5, 14.5, 8.0, 12.0, 3.0, 98.0, 22.0,
    12.0, 21.98, 12.68, 21.91, 13.36, 21.8, 14.02, 21.64, 14.66, 21.45, 15.28, 21.21, 15.89, 20.94, 16.48, 20.63, 17.05, 20.29, 17.59, 19.92,
    18.11, 19.51, 18.6, 19.07, 19.07, 18.6, 19.51, 18.11, 19.92, 17.59, 20.29, 17.05, 20.63, 16.48, 20.94, 15.89, 21.21, 15.28, 21.45, 14.66,
    21.64, 14.02, 21.8, 13.36, 21.91, 12.68, 21.98, 12.0, 22.0, 11.32, 21.98, 10.64, 21.91, 9.98, 21.8, 9.34, 21.64, 8.72, 21.45, 8.11,
    21.21, 7.52, 20.94, 6.95, 20.63, 6.41, 20.29, 5.89, 19.92, 5.4, 19.51, 4.93, 19.07, 4.49, 18.6, 4.08, 18.11, 3.71, 17.59, 3.37,
    17.05, 3.06, 16.48, 2.79, 15.89, 2.55, 15.28, 2.36, 14.66, 2.2, 14.02, 2.09, 13.36, 2.02, 12.68, 2.0, 12.0, 2.02, 11.32, 2.09,
    10.64, 2.2, 9.98, 2.36, 9.34, 2.55, 8.72, 2.79, 8.11, 3.06, 7.52, 3.37, 6.95, 3.71, 6.41, 4.08, 5.89, 4.49, 5.4, 4.93,
    4.93, 5.4, 4.49, 5.89, 4.08, 6.41, 3.71, 6.95, 3.37, 7.52, 3.06, 8.11, 2.79, 8.72, 2.55, 9.34, 2.36, 9.98, 2.2, 10.64,
    2.09, 11.32, 2.02, 12.0, 2.0, 12.68, 2.02, 13.36, 2.09, 14.02, 2.2, 14.66, 2.36, 15.28, 2.55, 15.89, 2.79, 16.48, 3.06, 17.05,
    3.37, 17.59, 3.71, 18.11, 4.08, 18.6, 4.49, 19.07, 4.93, 19.51, 5.4, 19.92, 5.89, 20.29, 6.41, 20.63, 6.95, 20.94, 7.52, 21.21,
    8.11, 21.45, 8.72, 21.64, 9.34, 21.8, 9.98, 21.91, 10.64, 21.98, 11.32, 22.0, 12.0, 22.0, 12.0, 2.0, 15.0, 9.0, 9.0, 15.0,
    2.0, 9.0, 9.0, 15.0, 15.0, 9.0, 3.0, 5.8, 11.3, 2.0, 22.0, 12.7, 18.21, 2.0, 4.0, 3.0, 4.01, 3.0, 2.0, 22.0,
    8.0, 22.01, 8.0, 2.0, 15.0, 2.0, 15.01, 2.0, 2.0, 22.0, 20.0, 22.01, 20.0, 25.0, 22.0, 2.0, 19.76, 2.75, 19.34, 2.93,
    18.96, 3.16, 18.63, 3.45, 18.34, 3.78, 18.11, 4.15, 17.94, 4.55, 17.83, 4.97, 17.78, 5.42, 17.8, 5.87, 17.79, 6.29, 17.66, 6.68,
    17.44, 7.01, 17.14, 7.27, 16.77, 7.44, 16.35, 7.5, 15.97, 7.5, 15.55, 7.55, 15.17, 7.69, 14.83, 7.91, 14.55, 8.19, 14.34, 8.54,
    14.21, 8.94, 14.0, 10.0, 14.0, 22.0, 13.0, 21.18, 12.67, 20.75, 12.57, 20.32, 12.6, 19.93, 12.76, 19.59, 13.01, 19.34, 13.36, 19.2,
    13.78, 19.08, 14.18, 18.85, 14.51, 18.55, 14.77, 18.18, 14.94, 17.77, 15.0, 17.0, 15.0, 14.0, 11.0, 2.0, 11.33, 2.82, 11.43, 3.25,
    11.4, 3.68, 11.24, 4.07, 10.99, 4.41, 10.64, 4.66, 10.22, 4.8, 9.82, 4.92, 9.49, 5.14, 9.23, 5.45, 9.06, 5.82, 9.0, 6.23,
    9.0, 7.0, 54.0, 11.0, 13.0, 11.43, 13.45, 11.81, 13.91, 12.16, 14.36, 12.47, 14.82, 12.73, 15.27, 12.94, 15.7, 13.11, 16.12, 13.23,
    16.52, 13.29, 16.88, 13.31, 17.22, 13.26, 17.52, 13.16, 17.78, 13.0, 18.0, 12.78, 18.16, 12.52, 18.26, 12.22, 18.31, 11.88, 18.29, 11.52,
    18.23, 11.12, 18.11, 10.7, 17.94, 10.27, 17.73, 9.82, 17.47, 9.36, 17.16, 8.91, 16.81, 8.45, 16.43, 8.0, 16.0, 7.57, 15.55, 7.19,
    15.09, 6.84, 14.64, 6.53, 14.18, 6.27, 13.73, 6.06, 13.3, 5.89, 12.88, 5.77, 12.48, 5.71, 12.12, 5.69, 11.78, 5.74, 11.48, 5.84,
    11.22, 6.0, 11.0, 6.22, 10.84, 6.48, 10.74, 6.78, 10.69, 7.12, 10.71, 7.48, 10.77, 7.88, 10.89, 8.3, 11.06, 8.73, 11.27, 9.18,
    11.53, 9.64, 11.84, 10.09, 12.19, 10.55, 12.57, 11.0, 13.0, 11.0, 13.0, 4.0, 57.0, 11.02, 2.81, 11.2, 2.39, 11.55, 2.1, 12.0,
    2.0, 12.45, 2.1, 12.8, 2.39, 12.98, 2.81, 14.04, 8.37, 14.15, 8.76, 14.34, 9.11, 14.59, 9.41, 14.89, 9.66, 15.24, 9.85, 15.63,
    9.96, 21.19, 11.02, 21.61, 11.2, 21.9, 11.55, 22.0, 12.0, 21.9, 12.45, 21.61, 12.8, 21.19, 12.98, 15.63, 14.04, 15.24, 14.15, 14.89,
    14.34, 14.59, 14.59, 14.34, 14.89, 14.15, 15.24, 14.04, 15.63, 12.98, 21.19, 12.8, 21.61, 12.45, 21.9, 12.0, 22.0, 11.55, 21.9, 11.2,
    21.61, 11.02, 21.19, 9.96, 15.63, 9.85, 15.24, 9.66, 14.89, 9.41, 14.59, 9.11, 14.34, 8.76, 14.15, 8.37, 14.04, 2.81, 12.98, 2.39,
    12.8, 2.1, 12.45, 2.0, 12.0, 2.1, 11.55, 2.39, 11.2, 2.81, 11.02, 8.37, 9.96, 8.76, 9.85, 9.11, 9.66, 9.41, 9.41, 9.66,
    9.11, 9.85, 8.76, 9.96, 8.37, 11.02, 2.81, 2.0, 20.0, 2.0, 20.0, 6.0, 2.0, 22.0, 4.0, 18.0, 4.0, 30.0, 6.0, 20.0,
    5.95, 20.46, 5.8, 20.88, 5.56, 21.25, 5.25, 21.56, 4.88, 21.8, 4.46, 21.95, 4.0, 22.0, 3.54, 21.95, 3.12, 21.8, 2.75, 21.56,
    2.44, 21.25, 2.2, 20.88, 2.05, 20.46, 2.0, 20.0, 2.05, 19.54, 2.2, 19.12, 2.44, 18.75, 2.75, 18.44, 3.12, 18.2, 3.54, 18.05,
    4.0, 18.0, 4.46, 18.05, 4.88, 18.2, 5.25, 18.44, 5.56, 18.75, 5.8, 19.12, 5.95, 19.54, 6.0, 20.0, 6.0, 20.0, 2.0, 3.0,
    12.0, 19.0, 5.0, 12.0, 12.0, 5.0, 2.0, 19.0, 12.0, 5.0, 12.0, 2.0, 2.0, 5.0, 12.0, 19.0, 12.0, 3.0, 12.0, 5.0,
    19.0, 12.0, 12.0, 19.0, 2.0, 3.0, 5.0, 12.0, 12.0, 5.0, 19.0, 12.0, 2.0, 12.0, 19.0, 12.0, 5.0, 2.0, 2.0, 12.0,
    5.0, 12.0, 19.0, 3.0, 19.0, 12.0, 12.0, 19.0, 5.0, 12.0, 3.0, 18.0, 13.0, 12.0, 12.92, 12.39, 12.71, 12.71, 12.39, 12.92,
    12.0, 13.0, 11.61, 12.92, 11.29, 12.71, 11.08, 12.39, 11.0, 12.0, 11.08, 11.61, 11.29, 11.29, 11.61, 11.08, 12.0, 11.0, 12.39, 11.08,
    12.71, 11.29, 12.92, 11.61, 13.0, 12.0, 13.0, 12.0, 18.0, 20.0, 12.0, 19.92, 12.39, 19.71, 12.71, 19.39, 12.92, 19.0, 13.0, 18.61,
    12.92, 18.29, 12.71, 18.08, 12.39, 18.0, 12.0, 18.08, 11.61, 18.29, 11.29, 18.61, 11.08, 19.0, 11.0, 19.39, 11.08, 19.71, 11.29, 19.92,
    11.61, 20.0, 12.0, 20.0, 12.0, 18.0, 6.0, 12.0, 5.92, 12.39, 5.71, 12.71, 5.39, 12.92, 5.0, 13.0, 4.61, 12.92, 4.29, 12.71,
    4.08, 12.39, 4.0, 12.0, 4.08, 11.61, 4.29, 11.29, 4.61, 11.08, 5.0, 11.0, 5.39, 11.08, 5.71, 11.29, 5.92, 11.61, 6.0, 12.0,
    6.0, 12.0, 4.0, 23.0, 12.0, 15.0, 12.0, 20.0, 12.09, 19.98, 12.32, 19.93, 12.68, 19.84, 13.13, 19.71, 13.64, 19.54, 14.17, 19.33,
    14.71, 19.07, 15.21, 18.76, 15.65, 18.41, 16.0, 18.0, 16.24, 17.52, 16.39, 16.97, 16.47, 16.39, 16.48, 15.78, 16.44, 15.18, 16.36, 14.61,
    16.27, 14.09, 16.17, 13.65, 16.09, 13.3, 16.02, 13.08, 16.0, 13.0, 39.0, 4.5, 16.5, 4.15, 16.86, 3.83, 17.31, 3.55, 17.81, 3.31,
    18.36, 3.11, 18.92, 2.94, 19.47, 2.8, 20.0, 2.69, 20.48, 2.6, 20.9, 2.54, 21.22, 2.51, 21.43, 2.5, 21.5, 2.57, 21.49, 2.78,
    21.46, 3.1, 21.4, 3.52, 21.31, 4.0, 21.2, 4.53, 21.06, 5.08, 20.89, 5.64, 20.69, 6.19, 20.45, 6.69, 20.17, 7.14, 19.85, 7.5,
    19.5, 7.76, 19.12, 7.93, 18.69, 8.01, 18.25, 8.0, 17.8, 7.9, 17.36, 7.7, 16.95, 7.41, 16.59, 7.04, 16.3, 6.63, 16.11, 6.2,
    16.01, 5.75, 15.99, 5.31, 16.07, 4.89, 16.24, 4.5, 16.5, 68.0, 9.0, 12.0, 9.18, 11.54, 9.37, 11.09, 9.58, 10.64, 9.79, 10.2,
    10.01, 9.76, 10.25, 9.32, 10.49, 8.89, 10.74, 8.47, 11.0, 8.05, 11.31, 7.59, 11.63, 7.14, 11.97, 6.7, 12.33, 6.29, 12.7, 5.89,
    13.09, 5.5, 13.49, 5.14, 13.91, 4.79, 14.34, 4.46, 14.79, 4.15, 15.25, 3.86, 15.71, 3.59, 16.19, 3.34, 16.68, 3.11, 17.18, 2.9,
    17.69, 2.71, 18.21, 2.55, 18.73, 2.4, 19.26, 2.28, 19.8, 2.18, 20.34, 2.1, 20.89, 2.04, 21.44, 2.01, 22.0, 2.0, 22.0, 2.35,
    21.98, 2.72, 21.96, 3.11, 21.92, 3.52, 21.87, 3.94, 21.8, 4.37, 21.71, 4.82, 21.6, 5.28, 21.48, 5.75, 21.33, 6.23, 21.16, 6.72,
    20.96, 7.21, 20.73, 7.7, 20.48, 8.2, 20.19, 8.7, 19.88, 9.2, 19.52, 9.69, 19.14, 10.19, 18.72, 10.68, 18.26, 11.16, 17.76, 11.63,
    17.21, 12.1, 16.63, 12.56, 16.0, 13.0, 15.58, 13.26, 15.15, 13.51, 14.71, 13.75, 14.27, 13.99, 13.83, 14.21, 13.38, 14.42, 12.92, 14.63,
    12.46, 14.82, 12.0, 15.0, 9.0, 12.0, 24.0, 9.0, 12.0, 4.0, 12.0, 4.02, 11.91, 4.07, 11.68, 4.16, 11.32, 4.29, 10.87, 4.46,
    10.36, 4.67, 9.83, 4.93, 9.29, 5.24, 8.79, 5.59, 8.35, 6.0, 8.0, 6.44, 7.77, 6.93, 7.63, 7.47, 7.55, 8.02, 7.53, 8.57,
    7.56, 9.11, 7.62, 9.61, 7.7, 10.06, 7.8, 10.45, 7.89, 10.74, 7.97, 10.93, 8.03, 11.0, 8.05, 2.0, 34.0, 10.03, 4.29, 9.64,
    4.11, 9.23, 4.01, 8.82, 4.01, 8.41, 4.09, 8.02, 4.26, 7.67, 4.51, 7.39, 4.82, 7.18, 5.18, 7.05, 5.58, 7.0, 6.0, 7.0,
    18.0, 7.05, 18.42, 7.18, 18.82, 7.39, 19.18, 7.67, 19.49, 8.02, 19.74, 8.41, 19.91, 8.82, 19.99, 9.23, 19.99, 9.64, 19.89, 10.03,
    19.71, 20.03, 13.72, 20.36, 13.47, 20.63, 13.16, 20.83, 12.81, 20.96, 12.42, 21.0, 12.0, 20.96, 11.59, 20.83, 11.2, 20.63, 10.84, 20.36,
    10.54, 20.03, 10.29, 10.03, 4.29, 2.0, 3.0, 4.0, 3.0, 20.0, 2.0, 31.0, 12.0, 6.0, 11.94, 5.53, 11.78, 5.09, 11.52, 4.7,
    11.18, 4.39, 10.77, 4.15, 10.31, 4.02, 9.84, 4.01, 9.38, 4.1, 8.96, 4.29, 8.59, 4.59, 2.59, 10.59, 2.3, 10.95, 2.11, 11.35,
    2.01, 11.78, 2.01, 12.22, 2.11, 12.65, 2.3, 13.05, 2.59, 13.41, 8.59, 19.41, 8.96, 19.71, 9.38, 19.9, 9.84, 19.99, 10.31, 19.98,
    10.77, 19.85, 11.18, 19.61, 11.52, 19.3, 11.78, 18.91, 11.94, 18.47, 12.0, 18.0, 12.0, 6.0, 31.0, 22.0, 6.0, 21.94, 5.53, 21.78,
    5.09, 21.52, 4.7, 21.18, 4.39, 20.77, 4.15, 20.31, 4.02, 19.84, 4.01, 19.38, 4.1, 18.96, 4.29, 18.59, 4.59, 12.59, 10.59, 12.3,
    10.95, 12.11, 11.35, 12.01, 11.78, 12.01, 12.22, 12.11, 12.65, 12.3, 13.05, 12.59, 13.41, 18.59, 19.41, 18.96, 19.71, 19.38, 19.9, 19.84,
    19.99, 20.31, 19.98, 20.77, 19.85, 21.18, 19.61, 21.52, 19.3, 21.78, 18.91, 21.94, 18.47, 22.0, 18.0, 22.0, 6.0, 4.0, 11.0, 10.27,
    21.0, 10.52, 21.34, 10.83, 21.62, 11.18, 21.83, 11.58, 21.96, 12.0, 22.0, 12.42, 21.96, 12.82, 21.83, 13.17, 21.62, 13.48, 21.34, 13.73,
    21.0, 15.0, 22.0, 8.0, 21.99, 7.51, 21.95, 7.03, 21.89, 6.56, 21.81, 6.1, 21.71, 5.65, 21.59, 5.21, 21.45, 4.77, 21.29, 4.35,
    21.11, 3.94, 20.92, 3.53, 20.71, 3.13, 20.49, 2.75, 20.25, 2.37, 20.0, 2.0, 90.0, 3.26, 15.32, 3.06, 15.65, 3.0, 16.03, 3.09,
    16.4, 3.31, 16.72, 3.62, 16.93, 4.0, 17.0, 20.0, 17.0, 20.38, 16.93, 20.69, 16.72, 20.91, 16.41, 21.0, 16.03, 20.94, 15.66, 20.74,
    15.33, 20.5, 15.08, 20.27, 14.84, 20.04, 14.58, 19.81, 14.31, 19.58, 14.02, 19.37, 13.71, 19.16, 13.38, 18.96, 13.03, 18.78, 12.64, 18.61,
    12.22, 18.46, 11.76, 18.33, 11.26, 18.21, 10.71, 18.12, 10.11, 18.06, 9.47, 18.01, 8.76, 18.0, 8.0, 17.98, 7.53, 17.93, 7.07, 17.84,
    6.62, 17.72, 6.19, 17.57, 5.77, 17.39, 5.36, 17.18, 4.97, 16.94, 4.6, 16.68, 4.25, 16.39, 3.92, 16.08, 3.61, 15.75, 3.32, 15.4,
    3.06, 15.03, 2.82, 14.64, 2.61, 14.23, 2.43, 13.81, 2.28, 13.38, 2.16, 12.93, 2.07, 12.47, 2.02, 12.0, 2.0, 11.53, 2.02, 11.07,
    2.07, 10.62, 2.16, 10.19, 2.28, 9.77, 2.43, 9.36, 2.61, 8.97, 2.82, 8.6, 3.06, 8.25, 3.32, 7.92, 3.61, 7.61, 3.92, 7.32,
    4.25, 7.06, 4.6, 6.82, 4.97, 6.61, 5.36, 6.43, 5.77, 6.28, 6.19, 6.16, 6.62, 6.07, 7.07, 6.02, 7.53, 6.0, 8.0, 5.99,
    8.76, 5.94, 9.47, 5.88, 10.11, 5.79, 10.71, 5.67, 11.26, 5.54, 11.76, 5.39, 12.22, 5.22, 12.64, 5.04, 13.03, 4.84, 13.38, 4.63,
    13.71, 4.42, 14.02, 4.19, 14.31, 3.96, 14.58, 3.73, 14.83, 3.5, 15.08, 3.26, 15.32, 15.0, 4.0, 2.0, 3.75, 2.37, 3.51, 2.75,
    3.29, 3.13, 3.08, 3.53, 2.89, 3.94, 2.71, 4.35, 2.55, 4.77, 2.41, 5.21, 2.29, 5.65, 2.19, 6.1, 2.11, 6.56, 2.05, 7.03,
    2.01, 7.51, 2.0, 8.0, 8.0, 25.0, 19.07, 4.93, 18.66, 4.54, 18.23, 4.18, 17.79, 3.85, 17.34, 3.54, 16.87, 3.26, 16.38, 3.01,
    15.89, 2.79, 15.39, 2.59, 14.87, 2.42, 14.35, 2.28, 13.83, 2.17, 13.3, 2.08, 12.76, 2.03, 12.23, 2.0, 11.69, 2.0, 11.15, 2.03,
    10.61, 2.09, 10.08, 2.18, 9.55, 2.3, 9.02, 2.45, 8.5, 2.63, 7.99, 2.83, 7.48, 3.07, 6.99, 3.34, 2.0, 4.0, 6.0, 4.01,
    6.0, 73.0, 2.29, 9.62, 2.18, 10.15, 2.09, 10.67, 2.03, 11.2, 2.0, 11.72, 2.0, 12.24, 2.03, 12.76, 2.08, 13.28, 2.16, 13.79,
    2.27, 14.3, 2.4, 14.79, 2.55, 15.28, 2.73, 15.76, 2.94, 16.24, 3.17, 16.7, 3.42, 17.14, 3.7, 17.58, 4.0, 18.0, 4.32, 18.41,
    4.66, 18.8, 5.03, 19.17, 5.41, 19.53, 5.82, 19.87, 6.25, 20.18, 6.7, 20.48, 7.16, 20.75, 7.63, 21.0, 8.11, 21.22, 8.6, 21.41,
    9.1, 21.57, 9.6, 21.71, 10.1, 21.82, 10.61, 21.91, 11.13, 21.97, 11.64, 22.0, 12.15, 22.0, 12.67, 21.98, 13.18, 21.94, 13.69, 21.86,
    14.19, 21.76, 14.69, 21.64, 15.19, 21.48, 15.67, 21.31, 16.15, 21.1, 16.62, 20.87, 17.08, 20.62, 17.53, 20.34, 17.96, 20.03, 18.39, 19.7,
    18.79, 19.35, 19.17, 18.97, 19.53, 18.58, 19.87, 18.18, 20.18, 17.76, 20.47, 17.33, 20.73, 16.88, 20.97, 16.42, 21.19, 15.96, 21.38, 15.48,
    21.55, 14.99, 21.69, 14.5, 21.8, 14.0, 21.89, 13.49, 21.95, 12.98, 21.99, 12.47, 22.0, 11.95, 21.99, 11.43, 21.94, 10.91, 21.87, 10.39,
    21.77, 9.88, 21.65, 9.37, 21.49, 8.86, 21.31, 8.35, 43.0, 16.24, 7.76, 15.89, 7.44, 15.52, 7.15, 15.14, 6.89, 14.73, 6.66, 14.32,
    6.46, 13.89, 6.3, 13.45, 6.17, 13.0, 6.08, 12.54, 6.02, 12.08, 5.99, 11.62, 6.0, 11.15, 6.05, 10.69, 6.13, 10.23, 6.25, 9.79,
    6.41, 9.36, 6.6, 8.95, 6.82, 8.56, 7.07, 8.19, 7.34, 7.84, 7.65, 7.52, 7.98, 7.23, 8.33, 6.96, 8.71, 6.73, 9.1, 6.52,
    9.52, 6.34, 9.95, 6.2, 10.39, 6.09, 10.86, 6.02, 11.32, 5.99, 11.79, 5.99, 12.26, 6.03, 12.72, 6.1, 13.18, 6.21, 13.62, 6.35,
    14.06, 6.53, 14.49, 6.74, 14.9, 6.97, 15.29, 7.24, 15.67, 7.54, 16.03, 7.87, 16.36, 8.23, 16.67, 2.0, 12.0, 18.0, 12.01, 18.0,
    13.0, 17.99, 11.66, 18.0, 12.14, 17.97, 12.62, 17.9, 13.09, 17.8, 13.55, 17.66, 14.0, 17.49, 14.43, 17.28, 14.86, 17.04, 15.26, 16.77,
    15.65, 16.46, 16.01, 16.13, 16.35, 15.77, 16.67, 30.0, 14.0, 12.0, 13.95, 12.46, 13.8, 12.88, 13.56, 13.25, 13.25, 13.56, 12.88, 13.8,
    12.46, 13.95, 12.0, 14.0, 11.54, 13.95, 11.12, 13.8, 10.75, 13.56, 10.44, 13.25, 10.2, 12.88, 10.05, 12.46, 10.0, 12.0, 10.05, 11.54,
    10.2, 11.12, 10.44, 10.75, 10.75, 10.44, 11.12, 10.2, 11.54, 10.05, 12.0, 10.0, 12.46, 10.05, 12.88, 10.2, 13.25, 10.44, 13.56, 10.75,
    13.8, 11.12, 13.95, 11.54, 14.0, 12.0, 14.0, 12.0, 2.0, 13.41, 10.59, 19.07, 4.93, 1.0, 60.0, 6.0, 14.0, 7.5, 11.1, 7.74,
    10.74, 8.04, 10.43, 8.4, 10.2, 8.81, 10.06, 9.24, 10.0, 20.0, 10.0, 20.46, 10.05, 20.88, 10.2, 21.26, 10.45, 21.58, 10.77, 21.82,
    11.17, 21.96, 11.6, 22.0, 12.05, 21.94, 12.5, 20.4, 18.5, 20.24, 18.92, 20.0, 19.28, 19.68, 19.59, 19.31, 19.81, 18.9, 19.95, 18.45,
    20.0, 4.0, 20.0, 3.54, 19.95, 3.12, 19.8, 2.75, 19.56, 2.44, 19.25, 2.2, 18.88, 2.05, 18.46, 2.0, 18.0, 2.0, 5.0, 2.05,
    4.54, 2.2, 4.12, 2.44, 3.75, 2.75, 3.44, 3.12, 3.2, 3.54, 3.05, 4.0, 3.0, 7.9, 3.0, 8.3, 3.04, 8.68, 3.15, 9.03,
    3.34, 9.34, 3.59, 9.59, 3.9, 10.4, 5.1, 10.65, 5.41, 10.95, 5.66, 11.3, 5.84, 11.67, 5.96, 12.07, 6.0, 18.0, 6.0, 18.46,
    6.05, 18.88, 6.2, 19.25, 6.44, 19.56, 6.75, 19.8, 7.12, 19.95, 7.54, 20.0, 8.0, 20.0, 10.0, 4.0, 3.0, 21.0, 16.0, 17.0,
    20.0, 13.0, 16.0, 2.0, 17.0, 20.0, 17.0, 4.0, 3.0, 3.0, 8.0, 7.0, 4.0, 11.0, 8.0, 2.0, 7.0, 4.0, 7.0, 20.0,
    2.0, 2.0, 12.0, 14.0, 16.0, 10.0, 73.0, 3.34, 19.0, 3.05, 18.47, 2.8, 17.93, 2.59, 17.38, 2.4, 16.82, 2.26, 16.26, 2.14,
    15.69, 2.06, 15.12, 2.01, 14.54, 2.0, 13.97, 2.02, 13.4, 2.07, 12.83, 2.15, 12.26, 2.27, 11.7, 2.41, 11.15, 2.59, 10.61, 2.8,
    10.07, 3.04, 9.55, 3.31, 9.04, 3.62, 8.55, 3.95, 8.07, 4.31, 7.61, 4.7, 7.16, 5.12, 6.74, 5.57, 6.34, 6.04, 5.97, 6.53,
    5.62, 7.04, 5.32, 7.56, 5.04, 8.09, 4.8, 8.63, 4.58, 9.17, 4.41, 9.73, 4.26, 10.29, 4.15, 10.86, 4.06, 11.43, 4.02, 12.0,
    4.0, 12.57, 4.02, 13.14, 4.06, 13.71, 4.15, 14.27, 4.26, 14.83, 4.41, 15.37, 4.58, 15.91, 4.8, 16.44, 5.04, 16.96, 5.32, 17.47,
    5.62, 17.96, 5.97, 18.43, 6.34, 18.88, 6.74, 19.3, 7.16, 19.69, 7.61, 20.05, 8.07, 20.38, 8.55, 20.69, 9.04, 20.96, 9.55, 21.2,
    10.07, 21.41, 10.61, 21.59, 11.15, 21.73, 11.7, 21.85, 12.26, 21.93, 12.83, 21.98, 13.4, 22.0, 13.97, 21.99, 14.54, 21.94, 15.12, 21.86,
    15.69, 21.74, 16.26, 21.6, 16.82, 21.41, 17.38, 21.2, 17.93, 20.95, 18.47, 20.66, 19.0
};
int64 icon_index(const std::string& name) {
    for (int64 i = 0; i < ICON_COUNT; i += 1)
        if (ICON_NAMES[i] == name) return i;
    return -1;
}
void icon_lines(int64 index, float64 cx, float64 cy, float64 size, color c) {
    float64 scale = size / 24.0, ox = cx - size * 0.5, oy = cy - size * 0.5;
    float64 weight = 2.0 * scale;
    if (weight < 1.0) weight = 1.0;
    int64 at = ICON_START[index];
    int64 strokes = static_cast<int64>(ICON_DATA[at]);
    at += 1;
    for (int64 s = 0; s < strokes; s += 1) {
        int64 count = static_cast<int64>(ICON_DATA[at]);
        at += 1;
        if (count < 0) { at += -count * 2; continue; }
        float64 lx = ICON_DATA[at] * scale, ly = ICON_DATA[at + 1] * scale;
        for (int64 i = 1; i < count; i += 1) {
            float64 x = ICON_DATA[at + i * 2] * scale, y = ICON_DATA[at + i * 2 + 1] * scale;
            if (i + 1 < count && fabs(x - lx) + fabs(y - ly) < 1.5) continue;
            line(vec2(ox + lx, oy + ly), vec2(ox + x, oy + y), c, weight);
            lx = x;
            ly = y;
        }
        at += count * 2;
    }
}
int64 icon_build(int64 index, int64 px, int64 fine) {
    float64 fk = static_cast<float64>(fine);
    float64 scale = static_cast<float64>(px) / 24.0, half = scale;
    int64 res = px * fine;
    std::vector<float64> cover;
    for (int64 i = 0; i < res * res; i += 1) cover.push_back(0.0);
    int64 at = ICON_START[index];
    int64 strokes = static_cast<int64>(ICON_DATA[at]);
    at += 1;
    for (int64 s = 0; s < strokes; s += 1) {
        int64 count = static_cast<int64>(ICON_DATA[at]);
        at += 1;
        bool dot = count < 0;
        if (dot) count = -count;
        std::vector<float64> xs, ys;
        float64 reach = half;
        if (dot) {
            float64 dot_x = 0.0, dot_y = 0.0;
            for (int64 i = 0; i < count; i += 1) { dot_x += ICON_DATA[at + i * 2]; dot_y += ICON_DATA[at + i * 2 + 1]; }
            dot_x = dot_x / static_cast<float64>(count) * scale;
            dot_y = dot_y / static_cast<float64>(count) * scale;
            reach = 0.0;
            for (int64 i = 0; i < count; i += 1) {
                float64 dx = ICON_DATA[at + i * 2] * scale - dot_x, dy = ICON_DATA[at + i * 2 + 1] * scale - dot_y;
                float64 d = sqrt(dx * dx + dy * dy);
                if (d > reach) reach = d;
            }
            reach += half;
            xs.push_back(dot_x); ys.push_back(dot_y);
            xs.push_back(dot_x); ys.push_back(dot_y);
        } else {
            for (int64 i = 0; i < count; i += 1) {
                xs.push_back(ICON_DATA[at + i * 2] * scale);
                ys.push_back(ICON_DATA[at + i * 2 + 1] * scale);
            }
        }
        for (uint64 i = 0; i + 1 < xs.size(); i += 1) {
            float64 ax = xs[i], ay = ys[i], bx = xs[i + 1], by = ys[i + 1];
            int64 x0 = static_cast<int64>(floor(((ax < bx ? ax : bx) - reach - 1.0) * fk)), x1 = static_cast<int64>(floor(((ax > bx ? ax : bx) + reach + 1.0) * fk));
            int64 y0 = static_cast<int64>(floor(((ay < by ? ay : by) - reach - 1.0) * fk)), y1 = static_cast<int64>(floor(((ay > by ? ay : by) + reach + 1.0) * fk));
            if (x0 < 0) x0 = 0;
            if (y0 < 0) y0 = 0;
            if (x1 > res - 1) x1 = res - 1;
            if (y1 > res - 1) y1 = res - 1;
            float64 ex = bx - ax, ey = by - ay, len2 = ex * ex + ey * ey;
            for (int64 y = y0; y <= y1; y += 1) {
                for (int64 x = x0; x <= x1; x += 1) {
                    float64 qx = (static_cast<float64>(x) + 0.5) / fk - ax, qy = (static_cast<float64>(y) + 0.5) / fk - ay;
                    float64 t = len2 > 0.000001 ? clampf((qx * ex + qy * ey) / len2, 0.0, 1.0) : 0.0;
                    float64 dx = qx - ex * t, dy = qy - ey * t;
                    float64 c = clampf(reach + 0.5 - sqrt(dx * dx + dy * dy), 0.0, 1.0);
                    uint64 cell = static_cast<uint64>(y * res + x);
                    if (c > cover[cell]) cover[cell] = c;
                }
            }
        }
        at += count * 2;
    }
    std::vector<uint8> pixels;
    for (int64 i = 0; i < res * res; i += 1) {
        uint8 v = static_cast<uint8>(cover[static_cast<uint64>(i)] * 255.0 + 0.5);
        pixels.push_back(v);
        pixels.push_back(v);
        pixels.push_back(v);
        pixels.push_back(v);
    }
    return render::create_texture(static_cast<uint32>(res), static_cast<uint32>(res), pixels);
}
int64 icon_tile(int64 index, int64 px) {
    uint64 key = static_cast<uint64>(index) * 4096 + static_cast<uint64>(px);
    if (icon_tiles.count(key) != 0) return icon_tiles[key];
    if (icon_budget <= 0) return 0;
    icon_budget -= 1;
    int64 tile = icon_build(index, px, 3);
    icon_tiles[key] = tile;
    return tile;
}
void icon_at(int64 index, float64 cx, float64 cy, float64 size, color c) {
    if (index < 0 || index >= ICON_COUNT) return;
    int64 px = static_cast<int64>(size + 0.5);
    if (px < 8) px = 8;
    if (px > 96) px = 96;
    int64 tile = icon_tile(index, px);
    if (tile == 0) return;
    float64 side = static_cast<float64>(px);
    render::draw_texture(tile, 0, vec2(floor(cx - side * 0.5 + 0.5), floor(cy - side * 0.5 + 0.5)), vec2(side, side), faded(c));
}
void icon(const std::string& name, float64 cx, float64 cy, float64 size, color c) {
    icon_at(icon_index(name), cx, cy, size, c);
}
const uint64 SALT_POP = 0x3a91c5e27b40d6f3ULL, SALT_TOAST = 0x9c14e8a35d7260b9ULL, SALT_K = 0x52f7ab0193cc4e6dULL,
             SALT_W = 0xc6083d5fe1a2974bULL, SALT_HUE = 0x1be4d2976a3f85c7ULL, SALT_CLOSE = 0x7d20b64c8f15e3a1ULL,
             SALT_PREV = 0x2f6c91d4a8e3570bULL;
float64 next_w = 0.0;
void same_line(float64 gap) { same_pending = true; same_gap = gap; }
void next_width(float64 w) { next_w = w; }
void place(float64 w, float64 h, float64& x, float64& y) {
    if (row_pending) {
        row_pending = false;
        x = row_slot_x + row_slot_w - w;
        y = row_slot_cy - h * 0.5;
    } else if (same_pending) {
        x = last_x + last_w + same_gap;
        y = last_y + (last_h - h) * 0.5;
        if (y + h + theme.gap > cur_y) cur_y = y + h + theme.gap;
    } else {
        x = cur_x + 12.0;
        y = cur_y;
        cur_y += h + theme.gap;
    }
    same_pending = false;
    last_x = x; last_y = y; last_w = w; last_h = h;
}
void control_slot(const std::string& label_text, float64 h, float64 share, float64& x, float64& y, float64& w) {
    if (row_pending) { take_row(h, x, y, w); return; }
    float64 rx = cur_x, ry = cur_y, rw = cur_w, rh = h > 40.0 ? h : 40.0;
    cur_y += rh + 2.0;
    text_in_row(visible(label_text), rx + 12.0, ry, rh, theme.text);
    w = rw * share;
    x = rx + rw - 6.0 - w;
    y = ry + (rh - h) * 0.5;
}
color ink_a(float64 a) { return with_alpha(theme.text, a); }
float64 row_hx = 0, row_hy = 0, row_hw = 0, row_hh = 0;
int64 seq_count = 0;
uint64 kid(uint64 id, uint64 k) { return id ^ (k * GOLDEN); }
bool take_control(float64 width, float64& x, float64& y, float64& w, float64& h) {
    if (!row_pending) return false;
    row_pending = false;
    h = 30.0;
    w = width > 0.0 && width < row_slot_w ? width : row_slot_w;
    x = floor(row_slot_x + row_slot_w - w + 0.5);
    y = floor(row_slot_cy - 15.0 + 0.5);
    last_x = x; last_y = y; last_w = w; last_h = h;
    return true;
}
bool field_slot(const std::string& label_text, float64 width, float64& x, float64& y, float64& w, float64& h) {
    if (!row_pending && visible(label_text).size() != 0) row(label_text, "");
    if (take_control(width, x, y, w, h)) { next_w = 0.0; return true; }
    h = 36.0;
    w = next_w > 0.0 ? next_w : cur_w - 12.0;
    next_w = 0.0;
    place(w, h, x, y);
    return false;
}
bool clip_begin(float64 x, float64 y, float64 w, float64 h, bool cut_to_page) {
    float64 top = y, bottom = y + h;
    if (cut_to_page) {
        if (top < clip_top) top = clip_top;
        if (bottom > clip_bottom) bottom = clip_bottom;
    }
    if (bottom <= top || w <= 0.0) return false;
    render::clip_push(vec2(x, top), vec2(w, bottom - top));
    return true;
}
Style style_grad(color a, color b, float64 angle) {
    Style st = style_solid(a, 0.0);
    st.fill_b = b;
    st.paint = 1;
    st.angle = angle;
    return st;
}
void paint_piece(float64 x, float64 y, float64 w, float64 h, Style st, float64 tl, float64 tr, float64 br, float64 bl) {
    st.r_tl = tl; st.r_tr = tr; st.r_br = br; st.r_bl = bl;
    paint_rect(x, y, w, h, st);
}
float64 saved_alpha = 1.0;
void begin_disabled(bool off) {
    saved_alpha = global_alpha;
    if (off) { disabled = true; global_alpha = global_alpha * 0.38; }
}
void end_disabled() { disabled = false; global_alpha = saved_alpha; }
void outline_w(float64 x, float64 y, float64 w, float64 h, color c, float64 rounding, float64 thickness) {
    render::draw_rect(vec2(x, y), vec2(w, h), faded(c), thickness, rounding, 15);
}
const int64 BTN_PRIMARY = 0, BTN_SECONDARY = 1, BTN_GHOST = 2, BTN_DANGER = 3, BTN_OUTLINE = 4;
const int64 NOTE_INFO = 0, NOTE_SUCCESS = 1, NOTE_WARNING = 2, NOTE_ERROR = 3;
color note_color(int64 kind) {
    if (kind == NOTE_SUCCESS) return theme.success;
    if (kind == NOTE_WARNING) return theme.warning;
    if (kind == NOTE_ERROR) return theme.danger;
    return theme.info;
}
color button_fill(int64 kind, float64 hover, float64 press) {
    if (kind == BTN_PRIMARY) return with_alpha(mix(theme.accent, theme.window_bg, 0.12 * hover + 0.10 * press), 1.0);
    if (kind == BTN_SECONDARY) return ink_a(0.045 + 0.045 * hover + 0.05 * press);
    if (kind == BTN_GHOST) return ink_a(0.065 * hover + 0.05 * press);
    if (kind == BTN_DANGER) return with_alpha(theme.danger, 0.13 + 0.08 * hover + 0.06 * press);
    return ink_a(0.045 * hover + 0.04 * press);
}
color button_ink(int64 kind) {
    if (kind == BTN_PRIMARY) return theme.accent_text;
    if (kind == BTN_DANGER) return theme.danger;
    return ink_a(0.92);
}
bool button_ex(const std::string& label_text, int64 kind, const std::string& icon_name, float64 height) {
    uint64 id = widget_id(label_text);
    std::string s = visible(label_text);
    int64 ic = icon_name.size() != 0 ? icon_index(icon_name) : -1;
    float64 tw = spring_smooth(kid(id, 5), s.size() == 0 ? 0.0 : text_size(s).x);
    float64 iw = ic >= 0 ? 18.0 + (s.size() == 0 ? 0.0 : 8.0) : 0.0;
    float64 natural = floor(tw + iw + (s.size() == 0 ? 20.0 : 34.0) + 0.999);
    float64 x, y, w, h, radius = 6.0;
    if (!take_control(natural, x, y, w, h)) {
        w = next_w > 0.0 ? next_w : natural;
        h = height;
        place(w, h, x, y);
        radius = theme.rounding < h * 0.5 ? theme.rounding : h * 0.5;
    }
    next_w = 0.0;
    bool hot, held;
    bool clicked = click_behavior(id, x, y, w, h, hot, held);
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), press = spring_snappy(id ^ SALT_IND, held ? 1.0 : 0.0);
    int64 current = static_cast<int64>(sget(id ^ SALT_K, static_cast<float64>(kind)));
    int64 previous = static_cast<int64>(sget(id ^ SALT_PREV, static_cast<float64>(kind)));
    if (current != kind) {
        previous = current;
        sset(id ^ SALT_PREV, static_cast<float64>(previous));
        sset(id ^ SALT_K, static_cast<float64>(kind));
        spring_reset(id ^ SALT_SHOWN, 0.0);
    }
    float64 turn = clampf(spring_smooth(id ^ SALT_SHOWN, 1.0), 0.0, 1.0);
    color bg = button_fill(kind, hover, press), ink = button_ink(kind);
    float64 edge = kind == BTN_SECONDARY || kind == BTN_OUTLINE ? 1.0 : 0.0;
    if (turn < 0.995) {
        bg = mix(button_fill(previous, hover, press), bg, turn);
        ink = mix(button_ink(previous), ink, turn);
        edge = (previous == BTN_SECONDARY || previous == BTN_OUTLINE ? 1.0 : 0.0) * (1.0 - turn) + edge * turn;
    }
    float64 dx = w * 0.015 * press, dy = h * 0.015 * press;
    if (bg.a > 0) fill(x + dx, y + dy, w - dx * 2.0, h - dy * 2.0, bg, radius);
    if (edge > 0.004) outline(x + dx, y + dy, w - dx * 2.0, h - dy * 2.0, ink_a((0.13 + 0.10 * hover) * edge), radius);
    float64 tx = x + w * 0.5 - (tw + iw) * 0.5;
    if (ic >= 0) {
        icon_at(ic, tx + 9.0, y + h * 0.5, 18.0, ink);
        tx += iw;
    }
    if (s.size() != 0) {
        if (clip_begin(x + 4.0, y, w - 8.0, h, true)) {
            text_in_row(s, tx + (tw - text_size(s).x) * 0.5, y, h, ink);
            render::clip_pop();
        }
    }
    return clicked;
}
bool button_kind(const std::string& label_text, int64 kind, const std::string& icon_name) { return button_ex(label_text, kind, icon_name, 36.0); }
bool button(const std::string& label_text) { return button_ex(label_text, BTN_SECONDARY, "", 36.0); }
bool small_button(const std::string& label_text, int64 kind) { return button_ex(label_text, kind, "", 28.0); }
std::string tip_text = "";
float64 tip_x = 0, tip_y = 0, tip_wait = 0;
uint64 tip_id = 0, tip_seen = 0;
void tooltip(uint64 id, const std::string& s, float64 x, float64 y, float64 w, float64 h) {
    if (tip_id != id) { tip_id = id; tip_wait = 0.0; }
    tip_seen = id;
    tip_text = s;
    tip_x = x + w * 0.5;
    tip_y = y + h + 8.0;
}
bool icon_button(const std::string& name, const std::string& icon_name, const std::string& tip) {
    uint64 id = widget_id(name);
    float64 x, y, w, h, radius = 6.0;
    if (take_control(30.0, x, y, w, h)) { x = x + w - 30.0; w = 30.0; }
    else {
        w = 36.0;
        h = 36.0;
        place(w, h, x, y);
        radius = theme.rounding;
    }
    bool hot, held;
    bool clicked = click_behavior(id, x, y, w, h, hot, held);
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), press = spring_snappy(id ^ SALT_IND, held ? 1.0 : 0.0);
    float64 in = w * 0.025 * press;
    color bg = button_fill(BTN_GHOST, hover, press);
    if (bg.a > 0) fill(x + in, y + in, w - in * 2.0, h - in * 2.0, bg, radius);
    icon(icon_name, x + w * 0.5, y + h * 0.5, 18.0, ink_a(0.62 + 0.32 * hover));
    if (hot && tip.size() != 0) tooltip(id, tip, x, y, w, h);
    return clicked;
}
void check_mark(float64 cx, float64 cy, float64 size, color c, float64 drawn) {
    if (drawn <= 0.04 || c.a < 3) return;
    float64 k = size / 16.0;
    float64 ax = cx - 4.6 * k, ay = cy + 0.2 * k, bx = cx - 1.4 * k, by = cy + 3.4 * k, ex = cx + 4.8 * k, ey = cy - 3.4 * k;
    float64 l1 = sqrt((bx - ax) * (bx - ax) + (by - ay) * (by - ay)), l2 = sqrt((ex - bx) * (ex - bx) + (ey - by) * (ey - by));
    float64 at = clampf(drawn, 0.0, 1.0) * (l1 + l2);
    if (at <= l1) {
        line(vec2(ax, ay), vec2(ax + (bx - ax) * at / l1, ay + (by - ay) * at / l1), c, 2.0);
        return;
    }
    float64 t = (at - l1) / l2;
    line(vec2(ax, ay), vec2(bx, by), c, 2.0);
    line(vec2(bx, by), vec2(bx + (ex - bx) * t, by + (ey - by) * t), c, 2.0);
    circle(vec2(bx, by), 1.0, c, 1.0, true);
}
bool check_box(uint64 id, const std::string& s, bool value, bool round) {
    float64 box = 18.0, x, y, w, h, cx, cy, hx, hy, hw, hh;
    bool in_row = !round && take_control(box, x, y, w, h);
    if (in_row) {
        hx = row_hx; hy = row_hy; hw = row_hw; hh = row_hh;
        cx = x + w - box * 0.5 - 6.0;
        cy = y + h * 0.5;
    } else {
        w = box + (s.size() != 0 ? 10.0 + text_size(s).x : 0.0);
        h = 32.0;
        place(w, h, x, y);
        hx = x; hy = y; hw = w; hh = h;
        cx = x + box * 0.5;
        cy = y + h * 0.5;
    }
    cx = floor(cx) + 0.0;
    cy = floor(cy) + 0.0;
    bool hot, held;
    bool clicked = click_behavior(id, hx, hy, hw, hh, hot, held);
    if (clicked) value = !value;
    float64 on = clampf(spring_smooth(id, value ? 1.0 : 0.0), 0.0, 1.0), hover = spring_snappy(id ^ SALT_IND, hot ? 1.0 : 0.0);
    float64 press = spring_snappy(kid(id, 2), held ? 1.0 : 0.0), half = box * 0.5 * (1.0 - 0.10 * press);
    color rim = ink_a((0.34 + 0.22 * hover) * (1.0 - on));
    if (round) {
        float64 dot = spring_bouncy(kid(id, 3), value ? 1.0 : 0.0);
        vec2 c = vec2(cx, cy);
        if (hover > 0.01) circle(c, half, ink_a(0.04 * hover), 1.0, true);
        if (rim.a > 2) circle(c, half - 0.6, rim, 1.25, false);
        if (on > 0.002) circle(c, half - 1.0, with_alpha(theme.accent, on), 2.0 * on, false);
        if (dot > 0.002) circle(c, 4.0 * dot * (1.0 - 0.10 * press), theme.accent, 1.0, true);
    } else {
        if (hover > 0.01) fill(cx - half, cy - half, half * 2.0, half * 2.0, ink_a(0.04 * hover), 5.0);
        if (rim.a > 2) outline_w(cx - half, cy - half, half * 2.0, half * 2.0, rim, 5.0, 1.25);
        if (on > 0.002) {
            float64 k = (0.45 + 0.55 * on) * half;
            fill(cx - k, cy - k, k * 2.0, k * 2.0, with_alpha(theme.accent, on), 5.0 * (0.45 + 0.55 * on));
        }
        check_mark(cx, cy, half * 2.0, with_alpha(theme.accent_text, on), spring(kid(id, 3), value ? 1.0 : 0.0, 0.36, 1.0));
    }
    if (s.size() != 0 && !in_row) text_in_row(s, cx + box * 0.5 + 10.0, y, h, ink_a(0.90));
    return clicked;
}
bool checkbox(const std::string& label_text, bool& value) {
    if (!check_box(widget_id(label_text), visible(label_text), value, false)) return false;
    value = !value;
    return true;
}
bool checkbox_flags(const std::string& label_text, int64& flags, int64 bit) {
    bool value = (flags & bit) != 0;
    if (!check_box(widget_id(label_text), visible(label_text), value, false)) return false;
    flags = value ? flags - bit : flags + bit;
    return true;
}
bool radio(const std::string& label_text, int64& value, int64 option) {
    if (!check_box(widget_id(label_text), visible(label_text), value == option, true)) return false;
    if (value == option) return false;
    value = option;
    return true;
}
bool selectable_at(uint64 id, float64 x, float64 y, float64 w, float64 h, const std::string& s, const std::string& icon_name, bool selected);
bool selectable(const std::string& label_text, bool selected, const std::string& icon_name) {
    uint64 id = widget_id(label_text);
    float64 x = cur_x, y = cur_y, w = cur_w, h = 34.0;
    cur_y += h + 6.0;
    row_pending = false;
    last_x = x; last_y = y; last_w = w; last_h = h;
    return selectable_at(id, x, y, w, h, visible(label_text), icon_name, selected);
}
std::vector<float64> tree_marks;
bool tree_node(const std::string& label_text, bool open_by_default, const std::string& icon_name) {
    uint64 id = widget_id(label_text);
    float64 col = cur_x + 12.0, x = cur_x + 6.0, y = cur_y, w = cur_w - 6.0, h = 32.0;
    cur_y += h + 6.0;
    row_pending = false;
    bool open = sget(id ^ SALT_OPEN, open_by_default ? 1.0 : 0.0) > 0.5;
    bool hot, held;
    if (click_behavior(id, x, y, w, h, hot, held)) {
        open = !open;
        sset(id ^ SALT_OPEN, open ? 1.0 : 0.0);
    }
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), turn = clampf(spring_smooth(id ^ SALT_IND, open ? 1.0 : 0.0), 0.0, 1.0);
    float64 press = spring_snappy(kid(id, 2), held ? 1.0 : 0.0), shade = 0.045 * hover + 0.03 * press, cy = y + h * 0.5;
    if (shade > 0.002) fill(x, y, w, h, ink_a(shade), 6.0);
    color c = mix(ink_a(0.48 + 0.3 * hover), theme.accent, turn);
    float64 ca = static_cast<float64>(c.a) / 255.0;
    if (turn < 0.98) icon("chevron-right", col + 7.5, cy, 15.0, with_alpha(c, ca * (1.0 - turn)));
    if (turn > 0.02) icon("chevron-down", col + 7.5, cy, 15.0, with_alpha(c, ca * turn));
    float64 tx = col + 22.0;
    if (icon_name.size() != 0) {
        icon(icon_name, tx + 8.0, cy, 16.0, mix(ink_a(0.62 + 0.2 * hover), theme.accent, 0.6 * turn));
        tx += 24.0;
    }
    text_in_row(visible(label_text), tx, y, h, ink_a(0.84 + 0.1 * (hover > turn ? hover : turn)));
    if (open) {
        tree_marks.push_back(floor(col + 7.5));
        tree_marks.push_back(cur_y);
        cur_x += 22.0;
        cur_w -= 22.0;
    }
    return open;
}
void tree_pop() {
    cur_x -= 22.0;
    cur_w += 22.0;
    if (tree_marks.size() < 2) return;
    float64 top = tree_marks[tree_marks.size() - 1], gx = tree_marks[tree_marks.size() - 2];
    tree_marks.pop_back();
    tree_marks.pop_back();
    float64 full = cur_y - 6.0 - top;
    if (full > 2.0) fill(gx, top, 1.0, full - 2.0, ink_a(0.10), 0.0);
}
void caption(const std::string& s) {
    float64 px = theme.font_px - 2.0, line_h = render::get_text_size(font, "Ag", px).y + 3.0;
    std::vector<std::string> lines = wrap(s, cur_w - 24.0, px);
    for (uint64 i = 0; i < lines.size(); i += 1)
        text_px(lines[i], cur_x + 12.0, cur_y + line_h * static_cast<float64>(i), theme.text_muted, px);
    cur_y += line_h * static_cast<float64>(lines.size()) + theme.gap;
}
void text_wrapped(const std::string& s, color c) {
    float64 line_h = text_size("Ag").y + 3.0;
    std::vector<std::string> lines = wrap(s, cur_w - 24.0, theme.font_px);
    for (uint64 i = 0; i < lines.size(); i += 1)
        text(lines[i], cur_x + 12.0, cur_y + line_h * static_cast<float64>(i), c);
    cur_y += line_h * static_cast<float64>(lines.size()) + theme.gap;
}
bool slider_float(const std::string& label_text, float64& value, float64 lo, float64 hi, int64 decimals) {
    uint64 id = widget_id(label_text);
    if (!row_pending && visible(label_text).size() != 0) row(label_text, "");
    float64 x, y, w, h;
    if (!take_control(0.0, x, y, w, h)) {
        w = cur_w - 12.0;
        h = 36.0;
        place(w, h, x, y);
    }
    float64 cy = floor(y + h * 0.5 + 0.5), box_w = 64.0, box_x = x + w - box_w, box_y = cy - 15.0;
    float64 aw = box_x - 12.0 - x, x0 = x + 8.0, x1 = x + aw - 8.0;
    bool hot, held;
    click_behavior(id, x, y, aw, h, hot, held);
    float64 before = value;
    if (held && hi > lo && x1 > x0) value = lo + (hi - lo) * clampf((mouse.x - x0) / (x1 - x0), 0.0, 1.0);
    value = clampf(value, lo, hi);
    float64 t = spring(kid(id, 1), hi > lo ? (value - lo) / (hi - lo) : 0.0, 0.12, 1.0);
    float64 hover = spring_snappy(id, hot || held ? 1.0 : 0.0), drag = spring_bouncy(id ^ SALT_IND, held ? 1.0 : 0.0);
    float64 d01 = clampf(drag, 0.0, 1.0);
    for (int64 i = 0; i <= 10; i += 1)
        fill(floor(x0 + (x1 - x0) * static_cast<float64>(i) / 10.0 + 0.5), cy + 6.0, 1.0, i % 5 == 0 ? 5.0 : 3.0, ink_a(0.14), 0.0);
    float64 track = 2.0 + hover, kx = x0 + (x1 - x0) * t;
    fill(x0, cy - track * 0.5, x1 - x0, track, ink_a(0.14), track * 0.5);
    float64 fw = kx - x0 > track ? kx - x0 : track;
    fill(x0, cy - track * 0.5, fw, track, theme.accent, track * 0.5);
    float64 swell = drag > 0.0 ? drag : 0.0, R = 8.0 + 1.5 * hover * (1.0 - d01) + 7.0 * swell;
    float64 trail = spring(kid(id, 3), kx - x0, 0.24, 0.5);
    color white = color(255, 255, 255, 255);
    if (swell > 0.02) {
        float64 tr = R * 0.72;
        Style drop = style_solid(with_alpha(theme.raised, 0.92 * d01), tr);
        drop.stroke = with_alpha(white, 0.5 * d01);
        drop.stroke_w = 1.0;
        paint_rect(x0 + trail - tr, cy - tr, tr * 2.0, tr * 2.0, drop);
    }
    Style knob = style_solid(with_alpha(theme.raised, 1.0), R);
    knob.stroke = mix(theme.accent, with_alpha(white, 0.8), 0.6 * d01);
    knob.stroke_w = 2.0 - 0.75 * d01;
    knob.shadow = color(0, 0, 0, static_cast<uint8>(76.0 - 25.0 * d01));
    knob.shadow_blur = 6.0 + 4.0 * d01;
    knob.shadow_y = 2.0 + d01;
    paint_rect(kx - R, cy - R, R * 2.0, R * 2.0, knob);
    std::string shown = format_number(value, decimals);
    fill(box_x, box_y, box_w, 30.0, ink_a(0.035 + 0.03 * hover), 6.0);
    outline(box_x, box_y, box_w, 30.0, ink_a(0.11 + 0.08 * d01), 6.0);
    vec2 size = render::get_text_size(font, shown, 14.0);
    text_px(shown, box_x + (box_w - size.x) * 0.5, box_y + (30.0 - size.y) * 0.5, mix(ink_a(0.86), theme.accent, d01), 14.0);
    if (drag > 0.01) {
        float64 scale = 0.6 + 0.4 * d01, lift = 8.0 + 7.0 * drag, px = 12.5 * scale;
        vec2 bs = render::get_text_size(font, shown, px);
        float64 bw = (render::get_text_size(font, shown, 12.5).x + 16.0) * scale, bh = 22.0 * scale, by = cy - lift - 18.0 * scale;
        float64 base_alpha = global_alpha;
        global_alpha = base_alpha * d01;
        Style bubble = style_solid(theme.accent, 6.0 * scale);
        bubble.shadow = color(0, 0, 0, 64);
        bubble.shadow_blur = 10.0;
        bubble.shadow_y = 3.0;
        paint_rect(kx - bw * 0.5, by - bh * 0.5, bw, bh, bubble);
        text_px(shown, kx - bs.x * 0.5, by - bs.y * 0.5, theme.accent_text, px);
        global_alpha = base_alpha;
    }
    return value != before;
}
bool slider_int(const std::string& label_text, int64& value, int64 lo, int64 hi) {
    float64 v = static_cast<float64>(value);
    slider_float(label_text, v, static_cast<float64>(lo), static_cast<float64>(hi), 0);
    int64 rounded = static_cast<int64>(v < 0 ? v - 0.5 : v + 0.5);
    bool changed = rounded != value;
    value = rounded;
    return changed;
}
bool vslider_float(const std::string& label_text, float64 w, float64 h, float64& value, float64 lo, float64 hi, int64 decimals) {
    uint64 id = widget_id(label_text);
    std::string name = visible(label_text);
    if (w <= 0.0) w = 40.0;
    if (h <= 0.0) h = 160.0;
    float64 x, y;
    place(w, h + (name.size() == 0 ? 24.0 : 44.0), x, y);
    bool hot, held;
    click_behavior(id, x, y, w, h, hot, held);
    float64 y0 = y + h - 10.0, y1 = y + 10.0, before = value;
    if (held && hi > lo) value = lo + (hi - lo) * clampf((y0 - mouse.y) / (y0 - y1), 0.0, 1.0);
    value = clampf(value, lo, hi);
    float64 t = spring(kid(id, 1), hi > lo ? (value - lo) / (hi - lo) : 0.0, 0.12, 1.0);
    float64 hover = spring_snappy(id, hot || held ? 1.0 : 0.0);
    float64 drag = spring_bouncy(kid(id, 2), held ? 1.0 : 0.0);
    float64 cx = floor(x + w * 0.5 + 0.5), ky = y0 + (y1 - y0) * t, tw = 2.0 + hover;
    fill(cx - tw * 0.5, y1, tw, y0 - y1, ink_a(0.14), tw * 0.5);
    float64 top = ky < y0 - tw ? ky : y0 - tw;
    fill(cx - tw * 0.5, top, tw, y0 - top, theme.accent, tw * 0.5);
    for (int64 i = 0; i <= 10; i += 1)
        fill(cx + 7.0, floor(y0 + (y1 - y0) * static_cast<float64>(i) / 10.0 + 0.5), i % 5 == 0 ? 6.0 : 3.0, 1.0, ink_a(0.14), 0.0);
    float64 swell = clampf(drag, 0.0, 1.3), R = 8.0 + 1.5 * hover + 6.0 * swell;
    float64 trail = spring(kid(id, 3), y0 - ky, 0.24, 0.5);
    if (swell > 0.02) {
        float64 tr = R * 0.72;
        Style drop = style_solid(with_alpha(theme.raised, 0.92 * clampf(swell, 0.0, 1.0)), tr);
        drop.stroke = with_alpha(color(255, 255, 255, 255), 0.5 * clampf(swell, 0.0, 1.0));
        drop.stroke_w = 1.0;
        paint_rect(cx - tr, y0 - trail - tr, tr * 2.0, tr * 2.0, drop);
    }
    Style knob = style_solid(with_alpha(theme.raised, 1.0), R);
    knob.stroke = mix(theme.accent, color(255, 255, 255, 255), 0.5 * clampf(swell, 0.0, 1.0));
    knob.stroke_w = 2.0;
    knob.shadow = color(0, 0, 0, static_cast<uint8>(76.0 + 30.0 * clampf(swell, 0.0, 1.0)));
    knob.shadow_blur = 6.0 + 4.0 * swell;
    knob.shadow_y = 2.0 + swell;
    paint_rect(cx - R, ky - R, R * 2.0, R * 2.0, knob);
    float64 small = 12.5, th = render::get_text_size(font, "Ag", small).y;
    std::string shown = format_number(value, decimals);
    text_px(shown, cx - render::get_text_size(font, shown, small).x * 0.5, y + h + 12.0 - th * 0.5, mix(ink_a(0.86), theme.accent, clampf(drag, 0.0, 1.0)), small);
    if (name.size() != 0) text_px(name, cx - render::get_text_size(font, name, small).x * 0.5, y + h + 32.0 - th * 0.5, ink_a(0.52), small);
    return value != before;
}
void progress_bar(float64 fraction) {
    float64 x, y, w, h;
    bool in_row = take_control(0.0, x, y, w, h);
    if (!in_row) {
        w = cur_w - 12.0;
        h = 24.0;
        place(w, h, x, y);
    }
    seq_count += 1;
    uint64 id = hash("##progress", win_id ^ id_scope) ^ (static_cast<uint64>(seq_count) * GOLDEN);
    bool note = fraction >= 0.0;
    float64 right = x + w - (in_row ? 7.0 : 0.0), tw = right - (note ? 48.0 : 0.0) - x, cy = floor(y + h * 0.5 + 0.5), th = 4.0;
    fill(x, cy - 2.0, tw, th, ink_a(0.09), 2.0);
    if (note) {
        float64 shown = clampf(spring_smooth(id, clampf(fraction, 0.0, 1.0)), 0.0, 1.0);
        float64 fw = tw * shown > th ? tw * shown : th;
        if (shown > 0.001) {
            Style bar = style_grad(theme.accent, mix(theme.accent, theme.accent2, 0.7), 0.0);
            bar.shadow = with_alpha(theme.accent, 0.35);
            bar.shadow_blur = 6.0;
            paint_piece(x, cy - 2.0, fw, th, bar, 2.0, 2.0, 2.0, 2.0);
        }
        std::string pct = format_number(clampf(fraction, 0.0, 1.0) * 100.0, 0) + "%";
        vec2 size = render::get_text_size(font, pct, 13.0);
        text_px(pct, right - size.x, cy - size.y * 0.5, ink_a(0.62), 13.0);
        return;
    }
    float64 t = clock_s * 0.75;
    t = t - floor(t);
    float64 e = t < 0.5 ? 4.0 * t * t * t : 1.0 - (2.0 - 2.0 * t) * (2.0 - 2.0 * t) * (2.0 - 2.0 * t) * 0.5;
    float64 a = e * 1.4 - 0.4, b = a + 0.38;
    float64 xa = x + tw * clampf(a, 0.0, 1.0), xb = x + tw * clampf(b, 0.0, 1.0);
    if (xb - xa > 1.0) fill(xa, cy - 2.0, xb - xa > th ? xb - xa : th, th, theme.accent, 2.0);
}
void progress(const std::string& label_text, float64 fraction) {
    row(label_text, "");
    progress_bar(fraction);
}
void spinner(float64 size) {
    float64 x, y;
    place(size, size, x, y);
    float64 rad = size * 0.5 - 1.5, t = clock_s;
    vec2 c = vec2(x + size * 0.5, y + size * 0.5);
    circle(c, rad, with_alpha(theme.accent, 0.14), 2.0, false);
    float64 sweep = 1.9 + 1.4 * sin(t * 2.6), from = t * 5.2;
    int64 steps = 14;
    vec2 prev = vec2(c.x + cos(from) * rad, c.y + sin(from) * rad);
    for (int64 i = 1; i <= steps; i += 1) {
        float64 a = from + sweep * static_cast<float64>(i) / static_cast<float64>(steps);
        vec2 p = vec2(c.x + cos(a) * rad, c.y + sin(a) * rad);
        line(prev, p, theme.accent, 2.0);
        prev = p;
    }
}
std::string typed_chars() {
    std::string add = "";
    if (!keys_polling) return add;
    bool shift = key_down(0x10);
    const std::string shifted = ")!@#$%^&*(";
    for (int64 k = 0x41; k <= 0x5a; k += 1)
        if (key_hit(k)) add += std::string(1, static_cast<char>(shift ? k : k + 0x20));
    for (int64 k = 0x30; k <= 0x39; k += 1)
        if (key_hit(k)) add += shift ? shifted.substr(static_cast<uint64>(k - 0x30), 1) : std::string(1, static_cast<char>(k));
    for (int64 k = 0x60; k <= 0x69; k += 1)
        if (key_hit(k)) add += std::string(1, static_cast<char>(k - 0x30));
    if (key_hit(0x20)) add += " ";
    if (key_hit(0xbe)) add += shift ? ">" : ".";
    if (key_hit(0x6e)) add += ".";
    if (key_hit(0xbc)) add += shift ? "<" : ",";
    if (key_hit(0xbd)) add += shift ? "_" : "-";
    if (key_hit(0x6d)) add += "-";
    if (key_hit(0xbb)) add += shift ? "+" : "=";
    if (key_hit(0xbf)) add += shift ? "?" : "/";
    if (key_hit(0xba)) add += shift ? ":" : ";";
    return add;
}
void field_frame_r(float64 x, float64 y, float64 w, float64 h, float64 hover, float64 focus, float64 radius) {
    focus = clampf(focus, 0.0, 1.0);
    if (focus > 0.004) outline_w(x - 3.0, y - 3.0, w + 6.0, h + 6.0, with_alpha(theme.accent, 0.18 * focus), radius + 3.0, 3.0);
    fill(x, y, w, h, ink_a(0.035 + 0.025 * hover + 0.015 * focus), radius);
    outline(x, y, w, h, mix(ink_a(0.12 + 0.06 * hover), with_alpha(theme.accent, 0.9), focus), radius);
}
void field_frame(float64 x, float64 y, float64 w, float64 h, float64 hover, float64 focus) { field_frame_r(x, y, w, h, hover, focus, theme.rounding); }
const int64 EDIT_DECIMAL = 1, EDIT_PASSWORD = 2, EDIT_HEX = 4;
uint64 ed_id = 0, ed_buf_id = 0;
int64 ed_caret = 0;
bool ed_all = false;
bool ed_escaped = false;
float64 ed_moved = 0.0;
std::string ed_buf = "";
bool key_rep(int64 code) {
    uint64 key = 0x5eed5eed00000000ULL + static_cast<uint64>(code);
    if (!keys_polling || !key_down(code)) {
        if (sget(key, 0.0) != 0.0) sset(key, 0.0);
        return false;
    }
    float64 held = sget(key, 0.0);
    bool fire = held == 0.0;
    held += real_dt > 0.0 ? real_dt : 0.001;
    if (!fire && held > 0.42) { fire = true; held -= 0.035; }
    sset(key, held);
    return fire;
}
float64 smooth01(float64 a, float64 b, float64 v) {
    float64 t = clampf((v - a) / (b - a), 0.0, 1.0);
    return t * t * (3.0 - 2.0 * t);
}
bool edit_text(uint64 id, float64 x, float64 y, float64 w, float64 h, std::string& value, int64 flags, const std::string& hint, float64 radius, uint64 max_length, bool& entered) {
    entered = false;
    bool password = (flags & EDIT_PASSWORD) != 0, code = (flags & EDIT_DECIMAL) != 0 || (flags & EDIT_HEX) != 0;
    float64 px = code ? 14.0 : theme.font_px, pad = 12.0, ix = x + pad, iw = w - pad * 2.0;
    std::string shown = value;
    if (password) {
        shown = "";
        for (uint64 i = 0; i < value.size(); i += 1) shown += "*";
    }
    float64 scroll_target = sget(kid(id, 7), 0.0);
    bool hot, held;
    click_behavior(id, x, y, w, h, hot, held);
    if (held && mouse_pressed) {
        focus_id = id;
        ed_id = id;
        ed_moved = clock_s;
        if (mouse_double) {
            ed_all = shown.size() != 0;
            ed_caret = static_cast<int64>(shown.size());
        } else {
            float64 at = mouse.x - ix + scroll_target, best = 1e30;
            ed_all = false;
            ed_caret = 0;
            for (uint64 i = 0; i <= shown.size(); i += 1) {
                float64 d = fabs(render::get_text_size(font, shown.substr(0, i), px).x - at);
                if (i == 0) d = fabs(at);
                if (d < best) { best = d; ed_caret = static_cast<int64>(i); }
            }
        }
    }
    if (focus_id == id && ed_id != id) {
        ed_id = id;
        ed_caret = static_cast<int64>(value.size());
        ed_all = false;
        ed_moved = clock_s;
    }
    if (focus_id == id && mouse_pressed && !hot) focus_id = 0;
    bool focused = focus_id == id, changed = false;
    if (focused) {
        int64 n = static_cast<int64>(value.size());
        if (ed_caret > n) ed_caret = n;
        if (ed_caret < 0) ed_caret = 0;
        if (keys_polling) {
            bool ctrl = key_down(0x11);
            int64 was = ed_caret;
            bool was_all = ed_all;
            if (key_rep(0x25)) { if (ed_all) ed_caret = 0; else if (ed_caret > 0) ed_caret -= 1; ed_all = false; }
            if (key_rep(0x27)) { if (ed_all) ed_caret = n; else if (ed_caret < n) ed_caret += 1; ed_all = false; }
            if (key_hit(0x24)) { ed_caret = 0; ed_all = false; }
            if (key_hit(0x23)) { ed_caret = n; ed_all = false; }
            if (ctrl && key_hit(0x41)) { ed_all = n > 0; ed_caret = n; }
            if (key_rep(0x08)) {
                if (ed_all) { value = ""; ed_caret = 0; changed = true; }
                else if (ed_caret > 0) {
                    value = value.substr(0, static_cast<uint64>(ed_caret - 1)) + value.substr(static_cast<uint64>(ed_caret));
                    ed_caret -= 1;
                    changed = true;
                }
                ed_all = false;
            }
            if (key_rep(0x2e)) {
                if (ed_all) { value = ""; ed_caret = 0; changed = true; }
                else if (ed_caret < static_cast<int64>(value.size())) {
                    value = value.substr(0, static_cast<uint64>(ed_caret)) + value.substr(static_cast<uint64>(ed_caret + 1));
                    changed = true;
                }
                ed_all = false;
            }
            if (!ctrl) {
                std::string typed = typed_chars(), add = "";
                if ((flags & EDIT_HEX) != 0) typed = upper(typed);
                for (uint64 i = 0; i < typed.size(); i += 1) {
                    char c = typed[i];
                    if ((flags & EDIT_DECIMAL) != 0 && !((c >= '0' && c <= '9') || c == '.' || c == '-' || c == '+' || c == 'e')) continue;
                    if ((flags & EDIT_HEX) != 0 && !((c >= '0' && c <= '9') || (c >= 'A' && c <= 'F') || c == '#')) continue;
                    add += typed.substr(i, 1);
                }
                if (add.size() != 0) {
                    if (ed_all) { value = ""; ed_caret = 0; ed_all = false; changed = true; }
                    if (value.size() + add.size() <= max_length) {
                        value = value.substr(0, static_cast<uint64>(ed_caret)) + add + value.substr(static_cast<uint64>(ed_caret));
                        ed_caret += static_cast<int64>(add.size());
                        changed = true;
                    }
                }
            }
            if (key_hit(0x0d)) entered = true;
            if (key_hit(0x1b)) { focus_id = 0; ed_escaped = true; }
            if (changed || was != ed_caret || was_all != ed_all) ed_moved = clock_s;
        }
        if (changed) {
            shown = value;
            if (password) {
                shown = "";
                for (uint64 i = 0; i < value.size(); i += 1) shown += "*";
            }
        }
    }
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), focus = clampf(spring_smooth(kid(id, 1), focus_id == id ? 1.0 : 0.0), 0.0, 1.0);
    float64 filled = clampf(spring_snappy(kid(id, 2), value.size() != 0 ? 1.0 : 0.0), 0.0, 1.0);
    field_frame_r(x, y, w, h, hover, focus, radius);
    vec2 size = render::get_text_size(font, shown, px);
    float64 th = render::get_text_size(font, "Ag", px).y, cy = floor(y + h * 0.5 + 0.5);
    float64 caret_x = focused ? (ed_caret <= 0 ? 0.0 : render::get_text_size(font, shown.substr(0, static_cast<uint64>(ed_caret)), px).x) : 0.0;
    if (focused) {
        if (caret_x - scroll_target > iw - 2.0) scroll_target = caret_x - iw + 2.0;
        if (caret_x - scroll_target < 0.0) scroll_target = caret_x;
        scroll_target = clampf(scroll_target, 0.0, size.x - iw + 2.0 > 0.0 ? size.x - iw + 2.0 : 0.0);
        sset(kid(id, 7), scroll_target);
    }
    float64 scroll = floor(spring(kid(id, 6), scroll_target, 0.14, 1.0) + 0.5);
    if (clip_begin(ix - 1.0, y + 1.0, iw + 3.0, h - 2.0, true)) {
        if (focused && ed_all && shown.size() != 0) fill(ix - scroll - 1.0, cy - 9.0, size.x + 2.0, 18.0, with_alpha(theme.accent, 0.28), 3.0);
        if (shown.size() != 0) text_px(shown, ix - scroll, cy - th * 0.5, ink_a(0.92), px);
        if (hint.size() != 0 && filled < 0.999) text_px(hint, ix + 4.0 * filled, cy - th * 0.5, ink_a(0.40 * (1.0 - filled)), px);
        render::clip_pop();
    }
    if (focused && held && mouse_pressed) spring_reset(kid(id, 5), caret_x);
    float64 glide = spring(kid(id, 5), caret_x, 0.10, 1.0);
    if (focus > 0.004 && focused) {
        float64 rest = clock_s - ed_moved, lit = 1.0;
        if (rest >= 0.55) {
            float64 ph = rest - 0.55;
            ph = ph - floor(ph / 1.06) * 1.06;
            lit = ph < 0.53 ? 1.0 - smooth01(0.43, 0.53, ph) : smooth01(0.96, 1.06, ph);
        }
        float64 a = lit * focus, bx = ix + glide - scroll;
        if (a > 0.004 && bx > x + 1.0 && bx < x + w - 1.0) {
            fill(bx - 3.5, cy - 9.0, 7.0, 18.0, with_alpha(theme.accent, 0.10 * a), 3.5);
            fill(bx - 0.9, cy - 8.0, 1.8, 16.0, with_alpha(theme.accent, a), 0.9);
        }
    }
    return changed;
}
bool text_input_ex(const std::string& label_text, std::string& value, uint64 max_length, const std::string& hint, bool password) {
    uint64 id = widget_id(label_text);
    if (!row_pending && visible(label_text).size() != 0) row(label_text, "");
    float64 x, y, w, h, radius = 6.0;
    if (!take_control(280.0, x, y, w, h)) {
        radius = theme.rounding;
        h = 36.0;
        if (next_w > 0.0) place(next_w, h, x, y);
        else {
            x = cur_x;
            y = cur_y;
            w = cur_w;
            cur_y += h + theme.gap;
            last_x = x; last_y = y; last_w = w; last_h = h;
        }
        if (next_w > 0.0) w = next_w;
    }
    next_w = 0.0;
    bool entered = false;
    bool changed = edit_text(id, x, y, w, h, value, password ? EDIT_PASSWORD : 0, hint, radius, max_length, entered);
    if (entered) focus_id = 0;
    return changed;
}
bool text_input(const std::string& label_text, std::string& value, uint64 max_length) {
    return text_input_ex(label_text, value, max_length, "", false);
}
bool text_multiline(const std::string& label_text, std::string& value, float64 height, uint64 max_length) {
    uint64 id = widget_id(label_text);
    float64 x = cur_x, y = cur_y, w = cur_w, h = height > 0.0 ? height : 148.0;
    cur_y += h + theme.gap;
    row_pending = false;
    bool hot, held;
    if (click_behavior(id, x, y, w, h, hot, held)) { focus_id = id; ed_moved = clock_s; }
    if (focus_id == id && mouse_pressed && !hot) focus_id = 0;
    bool focused = focus_id == id, changed = false;
    const std::string newline = std::string(1, static_cast<char>(10));
    if (focused && keys_polling) {
        std::string add = key_down(0x11) ? "" : typed_chars();
        if (key_hit(0x0d)) add += newline;
        if (add.size() != 0 && value.size() + add.size() <= max_length) { value += add; changed = true; }
        if (key_rep(0x08) && value.size() != 0) { value = value.substr(0, value.size() - 1); changed = true; }
        if (key_hit(0x1b)) focus_id = 0;
        if (changed) ed_moved = clock_s;
    }
    float64 focus = clampf(spring_smooth(kid(id, 1), focused ? 1.0 : 0.0), 0.0, 1.0);
    field_frame_r(x, y, w, h, spring_snappy(id, hot ? 1.0 : 0.0), focus, theme.rounding);
    std::vector<std::string> lines;
    std::string para = "";
    for (uint64 i = 0; i <= value.size(); i += 1) {
        if (i < value.size() && value[i] != static_cast<char>(10)) { para += value.substr(i, 1); continue; }
        std::vector<std::string> part = wrap(para, w - 26.0, theme.font_px);
        if (part.size() == 0) lines.push_back("");
        for (uint64 k = 0; k < part.size(); k += 1) lines.push_back(part[k]);
        para = "";
    }
    float64 line_h = 22.0, inner = h - 16.0, th = text_size("Ag").y;
    float64 total = line_h * static_cast<float64>(lines.size());
    float64 off = floor(spring(kid(id, 6), total > inner ? total - inner : 0.0, 0.16, 1.0) + 0.5);
    if (!clip_begin(x + 6.0, y + 2.0, w - 12.0, h - 4.0, true)) return changed;
    for (uint64 i = 0; i < lines.size(); i += 1)
        text(lines[i], x + 12.0, y + 8.0 + line_h * static_cast<float64>(i) + (line_h - th) * 0.5 - off, ink_a(0.92));
    if (focus > 0.004 && focused && lines.size() != 0) {
        float64 rest = clock_s - ed_moved, lit = 1.0;
        if (rest >= 0.55) {
            float64 ph = rest - 0.55;
            ph = ph - floor(ph / 1.06) * 1.06;
            lit = ph < 0.53 ? 1.0 - smooth01(0.43, 0.53, ph) : smooth01(0.96, 1.06, ph);
        }
        uint64 last = lines.size() - 1;
        float64 bx = x + 12.0 + text_size(lines[last]).x, by = y + 8.0 + line_h * static_cast<float64>(last) - off;
        fill(bx - 3.5, by + 2.0, 7.0, line_h - 4.0, with_alpha(theme.accent, 0.10 * lit * focus), 3.5);
        fill(bx - 0.9, by + 3.0, 1.8, line_h - 6.0, with_alpha(theme.accent, lit * focus), 0.9);
    }
    render::clip_pop();
    return changed;
}
std::string edit_buf = "";
uint64 edit_id = 0;
bool parse_number(const std::string& s, float64& out) {
    uint64 digits = 0, dots = 0;
    for (uint64 i = 0; i < s.size(); i += 1) {
        char c = s[i];
        if (c >= '0' && c <= '9') digits += 1;
        else if (c == '.') dots += 1;
        else if (c == '-' && i == 0) continue;
        else return false;
    }
    if (digits == 0 || dots > 1) return false;
    out = std::stod(s);
    return true;
}
bool edit_number(uint64 id, float64 x, float64 y, float64 w, float64 h, float64& value, int64 decimals, float64 radius, bool& entered) {
    std::string local = focus_id == id && ed_buf_id == id ? ed_buf : format_number(value, decimals);
    bool changed = edit_text(id, x, y, w, h, local, EDIT_DECIMAL, "", radius, 24, entered);
    if (focus_id == id) { ed_buf = local; ed_buf_id = id; }
    if (!changed) return false;
    float64 v = 0.0;
    if (!parse_number(local, v) || v == value) return false;
    value = v;
    return true;
}
bool step_button(uint64 id, float64 x, float64 y, float64 w, float64 h, const std::string& icon_name) {
    bool hot = hovered(x, y, w, h), fire = false;
    if (hot && mouse_pressed && active_id == 0) {
        active_id = id;
        fire = true;
        sset(id ^ SALT_K, 0.40);
    }
    bool held = active_id == id && mouse_down;
    if (held) {
        float64 wait = sget(id ^ SALT_K, 0.40) - dt;
        if (wait <= 0.0) { fire = true; wait = 0.06; }
        sset(id ^ SALT_K, wait);
    }
    float64 hover = spring_snappy(id, hot || held ? 1.0 : 0.0), press = spring_snappy(kid(id, 1), held ? 1.0 : 0.0);
    float64 in = w * 0.03 * press;
    fill(x + in, y + in, w - in * 2.0, h - in * 2.0, ink_a(0.04 + 0.05 * hover + 0.05 * press), 6.0);
    outline(x + in, y + in, w - in * 2.0, h - in * 2.0, ink_a(0.12), 6.0);
    icon(icon_name, x + w * 0.5, y + h * 0.5, 16.0, ink_a(0.6 + 0.35 * hover));
    return fire;
}
bool input_float(const std::string& label_text, float64& value, float64 step, int64 decimals) {
    uint64 id = widget_id(label_text);
    float64 step_w = step > 0.0 ? 68.0 : 0.0;
    float64 x, y, w, h;
    float64 radius = field_slot(label_text, 160.0 + step_w, x, y, w, h) ? 6.0 : theme.rounding;
    float64 before = value;
    bool entered = false;
    edit_number(id, x, y, w - step_w, h, value, decimals, radius, entered);
    if (entered) focus_id = 0;
    if (step > 0.0) {
        float64 delta = 0.0, cy = y + h * 0.5;
        if (step_button(kid(id, 20), x + w - 64.0, cy - 15.0, 30.0, 30.0, "minus")) delta = -step;
        if (step_button(kid(id, 21), x + w - 30.0, cy - 15.0, 30.0, 30.0, "plus")) delta = step;
        if (delta != 0.0) {
            if (focus_id == id) focus_id = 0;
            value += delta;
        }
    }
    return value != before;
}
bool input_int(const std::string& label_text, int64& value, int64 step) {
    float64 v = static_cast<float64>(value);
    input_float(label_text, v, static_cast<float64>(step), 0);
    int64 rounded = static_cast<int64>(v < 0 ? v - 0.5 : v + 0.5);
    bool changed = rounded != value;
    value = rounded;
    return changed;
}
bool drag_float(const std::string& label_text, float64& value, float64 speed, float64 lo, float64 hi, int64 decimals) {
    uint64 id = widget_id(label_text);
    float64 x, y, w, h;
    float64 radius = field_slot(label_text, 160.0, x, y, w, h) ? 6.0 : theme.rounding;
    float64 before = value;
    bool ranged = hi > lo;
    if (edit_id == id) {
        std::string local = ed_buf_id == id ? ed_buf : format_number(value, decimals);
        bool entered = false;
        edit_text(id, x, y, w, h, local, EDIT_DECIMAL, "", radius, 24, entered);
        ed_buf = local;
        ed_buf_id = id;
        if (entered || focus_id != id) {
            float64 v = 0.0;
            if (!ed_escaped && parse_number(local, v)) value = ranged ? clampf(v, lo, hi) : v;
            edit_id = 0;
            if (focus_id == id) focus_id = 0;
        }
        return value != before;
    }
    bool editing = false, hot = hovered(x, y, w, h);
    if (hot && mouse_pressed && active_id == 0) {
        if (mouse_double) {
            edit_id = id;
            focus_id = id;
            ed_id = id;
            ed_buf = format_number(value, decimals);
            ed_buf_id = id;
            ed_caret = static_cast<int64>(ed_buf.size());
            ed_all = true;
            ed_moved = clock_s;
        } else active_id = id;
    }
    if (active_id == id && mouse_down) value += mouse_dx * speed * (key_down(0x10) ? 10.0 : (key_down(0x12) ? 0.1 : 1.0));
    if (ranged) value = clampf(value, lo, hi);
    bool dragging = active_id == id && mouse_down && !editing;
    float64 hover = spring_snappy(id, hot || dragging ? 1.0 : 0.0), drag = spring_smooth(kid(id, 1), dragging ? 1.0 : 0.0);
    float64 focus = 0.0;
    fill(x, y, w, h, ink_a(0.035 + 0.025 * hover + 0.02 * drag), radius);
    if (ranged) {
        float64 t = spring(kid(id, 2), (value - lo) / (hi - lo), 0.12, 1.0), fw = w * clampf(t, 0.0, 1.0);
        if (fw > 1.0 && clip_begin(x, y, fw, h, true)) {
            fill(x, y, w, h, with_alpha(theme.accent, 0.12 + 0.08 * drag), radius);
            render::clip_pop();
        }
    }
    outline(x, y, w, h, mix(ink_a(0.12 + 0.06 * hover), with_alpha(theme.accent, 0.9), drag > focus ? drag : focus), radius);
    float64 cy = y + h * 0.5;
    std::string shown = format_number(value, decimals);
    float64 px = 14.0;
    vec2 size = render::get_text_size(font, shown, px);
    if (!editing && hover > 0.004) {
        icon("chevron-left", x + 14.0, cy, 14.0, ink_a(0.5 * hover));
        icon("chevron-right", x + w - 14.0, cy, 14.0, ink_a(0.5 * hover));
    }
    text_px(shown, x + (w - size.x) * 0.5, cy - size.y * 0.5, mix(ink_a(0.9), theme.accent, drag), px);
    if (editing && (now / 500000) % 2 == 0) fill(x + (w + size.x) * 0.5 + 1.0, y + 7.0, 1.5, h - 14.0, theme.accent, 0.0);
    return value != before;
}
bool drag_int(const std::string& label_text, int64& value, float64 speed, int64 lo, int64 hi) {
    uint64 key = widget_id(label_text) ^ SALT_PREV;
    float64 v = sget(key, static_cast<float64>(value));
    if (fabs(v - static_cast<float64>(value)) > 0.75) v = static_cast<float64>(value);
    drag_float(label_text, v, speed, static_cast<float64>(lo), static_cast<float64>(hi), 0);
    sset(key, v);
    int64 rounded = static_cast<int64>(v < 0 ? v - 0.5 : v + 0.5);
    bool changed = rounded != value;
    value = rounded;
    return changed;
}
const int64 MENU_DISABLED = 1, MENU_SEPARATOR = 2, MENU_SUB = 4;
uint64 menu_building = 0;
int64 menu_parent = -1;
float64 menu_hot_y = 0;
int64 popup_flag(uint64 i) { return i < popup_flags.size() ? popup_flags[i] : 0; }
int64 popup_parent_of(uint64 i) { return i < popup_parents.size() ? popup_parents[i] : -1; }
void popup_clear() {
    popup_items.clear();
    popup_keys.clear();
    popup_icons.clear();
    popup_flags.clear();
    popup_parents.clear();
}
void popup_start(uint64 id, int64 kind, float64 x, float64 y, float64 w) {
    popup_open = true;
    popup_opened_now = true;
    popup_id = id;
    popup_kind = kind;
    popup_x = x;
    popup_y = y;
    popup_w = w;
    popup_sub = -1;
    sub_shown = false;
    spring_reset(id ^ SALT_POP, 0.0);
}
bool combo(const std::string& label_text, const std::vector<std::string>& items, int64& index) {
    uint64 id = widget_id(label_text);
    if (!row_pending && visible(label_text).size() != 0) row(label_text, "");
    float64 x, y, w, h;
    if (!take_control(220.0, x, y, w, h)) {
        w = next_w > 0.0 ? next_w : cur_w - 12.0;
        place(w, 36.0, x, y);
        y += 3.0;
        h = 30.0;
    }
    next_w = 0.0;
    bool changed = false;
    if (popup_has_result && popup_result_id == id) {
        popup_has_result = false;
        if (popup_result != index) { index = popup_result; changed = true; }
    }
    bool hot, held;
    bool is_open = popup_open && popup_id == id;
    if (click_behavior(id, x, y, w, h, hot, held)) {
        if (is_open) popup_open = false;
        else {
            popup_start(id, 0, floor(x) - 1.0, y + h + 6.0, floor(w + 0.999) + 2.0);
            popup_clear();
            popup_items = items;
            popup_selected = index;
        }
    }
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), on = clampf(spring_smooth(id ^ SALT_IND, is_open ? 1.0 : 0.0), 0.0, 1.0);
    fill(x, y, w, h, ink_a(0.035 + 0.03 * hover), 6.0);
    outline(x, y, w, h, mix(ink_a(0.12), with_alpha(theme.accent, 0.8), on), 6.0);
    std::string current = index >= 0 && index < static_cast<int64>(items.size()) ? items[static_cast<uint64>(index)] : "";
    if (clip_begin(x + 4.0, y, w - 34.0, h, true)) {
        text_in_row(current, x + 11.0, y, h, ink_a(0.92));
        render::clip_pop();
    }
    if (on < 0.98) icon("chevron-down", x + w - 16.0, y + h * 0.5, 16.0, ink_a((0.5 + 0.3 * hover) * (1.0 - on)));
    if (on > 0.02) icon("chevron-up", x + w - 16.0, y + h * 0.5, 16.0, ink_a((0.5 + 0.3 * hover) * on));
    return changed;
}
bool begin_menu_id(uint64 id) {
    bool live = (popup_open && popup_kind == 1 && popup_id == id) || (popup_has_result && popup_result_id == id);
    if (!live) return false;
    popup_clear();
    menu_parent = -1;
    menu_building = id;
    return true;
}
void open_menu(const std::string& name) { popup_start(widget_id(name), 1, mouse.x + 2.0, mouse.y + 2.0, 236.0); }
bool begin_menu(const std::string& name) { return begin_menu_id(widget_id(name)); }
bool begin_context_menu(const std::string& name) {
    uint64 id = widget_id(name);
    if (right_pressed && hovered(last_x, last_y, last_w, last_h)) popup_start(id, 1, mouse.x + 2.0, mouse.y + 2.0, 210.0);
    return begin_menu_id(id);
}
int64 menu_push(const std::string& label_text, const std::string& shortcut, const std::string& icon_name, int64 flags) {
    int64 index = static_cast<int64>(popup_items.size());
    popup_items.push_back(label_text);
    popup_keys.push_back(shortcut);
    popup_icons.push_back(icon_name);
    popup_flags.push_back(flags);
    popup_parents.push_back(menu_parent);
    return index;
}
bool menu_item(const std::string& label_text, const std::string& shortcut, const std::string& icon_name, bool enabled) {
    int64 index = menu_push(label_text, shortcut, icon_name, enabled ? 0 : MENU_DISABLED);
    return popup_has_result && popup_result_id == menu_building && popup_result == index;
}
void menu_separator() { menu_push("", "", "", MENU_SEPARATOR); }
bool begin_submenu(const std::string& label_text) {
    menu_parent = -1;
    menu_parent = menu_push(label_text, "", "", MENU_SUB);
    return true;
}
void end_submenu() { menu_parent = -1; }
void end_menu() {
    if (popup_has_result && popup_result_id == menu_building) popup_has_result = false;
    menu_building = 0;
    menu_parent = -1;
}
float64 menu_width(int64 parent) { return 236.0; }
float64 menu_height(int64 parent) {
    float64 h = 6.0;
    for (uint64 i = 0; i < popup_items.size(); i += 1) {
        if (popup_parent_of(i) != parent) continue;
        h += ((popup_flag(i) & MENU_SEPARATOR) != 0 ? 7.0 : 34.0) + 6.0;
    }
    return h;
}
Style popup_style(float64 radius) {
    Style s = style_solid(theme.raised, radius);
    s.stroke = with_alpha(theme.text, 0.12);
    s.stroke_w = 1.0;
    s.shadow = color(0, 0, 0, 120);
    s.shadow_blur = 22.0;
    s.shadow_y = 8.0;
    return s;
}
int64 menu_rows(int64 parent, float64 x, float64 y, float64 w) {
    float64 rx = floor(x + 6.0), rw = floor(w - 12.0), iy = y + 6.0;
    int64 hot_item = -1;
    if (popup_kind == 0 && popup_selected >= 0) {
        uint64 key = kid(popup_id, 90);
        float64 target = 6.0 + 40.0 * static_cast<float64>(popup_selected);
        if (popup_opened_now) spring_reset(key, target);
        float64 at = spring_bouncy(key, target);
        fill(rx, y + at, rw, 34.0, with_alpha(theme.accent, 0.16), theme.rounding);
        outline(rx, y + at, rw, 34.0, with_alpha(theme.accent, 0.35), theme.rounding);
    }
    for (uint64 i = 0; i < popup_items.size(); i += 1) {
        if (popup_parent_of(i) != parent) continue;
        int64 flags = popup_flag(i);
        if ((flags & MENU_SEPARATOR) != 0) {
            fill(rx + 8.0, floor(iy + 3.5), rw - 16.0, 1.0, ink_a(0.08), 0.0);
            iy += 13.0;
            continue;
        }
        bool enabled = (flags & MENU_DISABLED) == 0, sub = (flags & MENU_SUB) != 0;
        bool hot = enabled && in_rect(rx, iy, rw, 34.0);
        bool lit = hot || (parent == -1 && static_cast<int64>(i) == popup_sub);
        uint64 rid = popup_id ^ ((i + 1) * GOLDEN) ^ SALT_PREV;
        float64 hover = spring_snappy(rid, lit ? 1.0 : 0.0), press = spring_snappy(kid(rid, 1), hot && mouse_down ? 1.0 : 0.0);
        bool chosen = popup_kind == 0 && static_cast<int64>(i) == popup_selected;
        float64 on = clampf(spring_smooth(kid(rid, 2), chosen ? 1.0 : 0.0), 0.0, 1.0);
        float64 shade = 0.065 * hover + 0.04 * press, cy = iy + 17.0;
        if (shade > 0.002) fill(rx, iy, rw, 34.0, ink_a(shade), theme.rounding);
        if (i < popup_icons.size() && popup_icons[i].size() != 0) icon(popup_icons[i], rx + 19.0, cy, 18.0, ink_a(enabled ? 0.62 + 0.3 * hover : 0.3));
        else if (on > 0.004) check_mark(rx + 19.0, cy, 16.0, with_alpha(theme.accent, on), on);
        float64 right = rx + rw - 12.0 - (sub ? 16.0 : 0.0), short_w = 0.0;
        if (i < popup_keys.size() && popup_keys[i].size() != 0) {
            vec2 ks = render::get_text_size(font, popup_keys[i], 13.0);
            short_w = ks.x + 12.0;
            text_px(popup_keys[i], right - ks.x, cy - ks.y * 0.5, ink_a(enabled ? 0.42 : 0.24), 13.0);
        }
        float64 room = right - short_w - (rx + 38.0);
        if (text_size(popup_items[i]).x <= room) text_in_row(popup_items[i], rx + 38.0, iy, 34.0, ink_a(enabled ? 0.92 : 0.34));
        else {
            render::clip_push(vec2(rx + 36.0, iy), vec2(room > 10.0 ? room + 2.0 : 12.0, 34.0));
            text_in_row(popup_items[i], rx + 38.0, iy, 34.0, ink_a(enabled ? 0.92 : 0.34));
            render::clip_pop();
        }
        if (sub) icon("chevron-right", rx + rw - 18.0, cy, 16.0, ink_a(0.5 + 0.4 * hover));
        if (hot) { hot_item = static_cast<int64>(i); menu_hot_y = iy; }
        iy += 40.0;
    }
    return hot_item;
}
int64 menu_panel(int64 parent, float64 x, float64 y, float64 w) {
    paint_rect(x, y, w, menu_height(parent), popup_style(18.0));
    return menu_rows(parent, x, y, w);
}
void rgb_to_hsv(color c, float64& h, float64& s, float64& v) {
    float64 r = static_cast<float64>(c.r) / 255.0, g = static_cast<float64>(c.g) / 255.0, b = static_cast<float64>(c.b) / 255.0;
    float64 hi = r > g ? (r > b ? r : b) : (g > b ? g : b), lo = r < g ? (r < b ? r : b) : (g < b ? g : b);
    float64 d = hi - lo;
    v = hi;
    s = hi > 0.0 ? d / hi : 0.0;
    if (d < 0.00001) return;
    if (hi == r) h = (g - b) / d + (g < b ? 6.0 : 0.0);
    else if (hi == g) h = (b - r) / d + 2.0;
    else h = (r - g) / d + 4.0;
    h = h / 6.0;
}
color hsv_to_rgb(float64 h, float64 s, float64 v) {
    h = (h - floor(h)) * 6.0;
    float64 sector = floor(h), f = h - sector;
    float64 p = v * (1.0 - s), q = v * (1.0 - s * f), t = v * (1.0 - s * (1.0 - f));
    float64 r = v, g = t, b = p;
    if (sector == 1.0) { r = q; g = v; b = p; }
    else if (sector == 2.0) { r = p; g = v; b = t; }
    else if (sector == 3.0) { r = p; g = q; b = v; }
    else if (sector == 4.0) { r = t; g = p; b = v; }
    else if (sector >= 5.0) { r = v; g = p; b = q; }
    return color(static_cast<uint8>(r * 255.0 + 0.5), static_cast<uint8>(g * 255.0 + 0.5), static_cast<uint8>(b * 255.0 + 0.5), 255);
}
std::string hex_text(color c, bool alpha = false) {
    const std::string digits = "0123456789ABCDEF";
    std::string out = "#";
    uint64 parts[4] = {static_cast<uint64>(c.r), static_cast<uint64>(c.g), static_cast<uint64>(c.b), static_cast<uint64>(c.a)};
    for (uint64 i = 0; i < (alpha ? 4 : 3); i += 1) out += digits.substr(parts[i] / 16, 1) + digits.substr(parts[i] % 16, 1);
    return out;
}
bool parse_hex(const std::string& text_in, color& out, bool alpha) {
    std::string h = text_in;
    if (h.size() != 0 && h[0] == '#') h = h.substr(1);
    if (h.size() != 6 && h.size() != 8) return false;
    int64 v[8];
    for (uint64 i = 0; i < h.size(); i += 1) {
        char ch = h[i];
        if (ch >= '0' && ch <= '9') v[i] = static_cast<int64>(ch) - 48;
        else if (ch >= 'A' && ch <= 'F') v[i] = static_cast<int64>(ch) - 55;
        else if (ch >= 'a' && ch <= 'f') v[i] = static_cast<int64>(ch) - 87;
        else return false;
    }
    uint8 a = out.a;
    if (h.size() == 8 && alpha) a = static_cast<uint8>(v[6] * 16 + v[7]);
    out = color(static_cast<uint8>(v[0] * 16 + v[1]), static_cast<uint8>(v[2] * 16 + v[3]), static_cast<uint8>(v[4] * 16 + v[5]), a);
    return true;
}
int64 ramp_texture(bool down) {
    if (down && ramp_down != 0) return ramp_down;
    if (!down && ramp_across != 0) return ramp_across;
    std::vector<uint8> pixels;
    for (int64 i = 0; i < 64; i += 1) {
        float64 a = static_cast<float64>(i) / 63.0;
        uint8 v = static_cast<uint8>((down ? a : 1.0 - a) * 255.0 + 0.5);
        for (int64 k = 0; k < 4; k += 1) pixels.push_back(v);
    }
    int64 made = down ? render::create_texture(1, 64, pixels) : render::create_texture(64, 1, pixels);
    if (down) ramp_down = made;
    else ramp_across = made;
    return made;
}
bool in_round(float64 px, float64 py, float64 x, float64 y, float64 w, float64 h, float64 r) {
    if (px < x || py < y || px > x + w || py > y + h) return false;
    float64 qx = px < x + r ? x + r - px : (px > x + w - r ? px - (x + w - r) : 0.0);
    float64 qy = py < y + r ? y + r - py : (py > y + h - r ? py - (y + h - r) : 0.0);
    return qx * qx + qy * qy <= r * r;
}
void checker_cells(float64 x, float64 y, float64 w, float64 h, float64 r, float64 cell, float64 from_x) {
    color dark = color(189, 189, 189, 255);
    int64 iy = 0;
    for (float64 cy = y; cy < y + h; cy += cell) {
        int64 ix = 0;
        for (float64 cx = x; cx < x + w; cx += cell) {
            if ((ix + iy) % 2 == 1 && cx + cell > from_x) {
                float64 a = cx > from_x ? cx : from_x, b = cx + cell < x + w ? cx + cell : x + w, c = cy + cell < y + h ? cy + cell : y + h;
                if (in_round(a + 0.5, cy + 0.5, x, y, w, h, r) && in_round(b - 0.5, cy + 0.5, x, y, w, h, r) &&
                    in_round(a + 0.5, c - 0.5, x, y, w, h, r) && in_round(b - 0.5, c - 0.5, x, y, w, h, r))
                    fill(a, cy, b - a, c - cy, dark, 0.0);
            }
            ix += 1;
        }
        iy += 1;
    }
}
void draw_swatch(float64 x, float64 y, float64 w, float64 h, float64 radius, color c, float64 glow) {
    if (glow > 0.004 && paint_ready()) {
        Style halo = style_solid(with_alpha(c, 0.0), radius);
        halo.shadow = with_alpha(c, 0.35 * glow * static_cast<float64>(c.a) / 255.0);
        halo.shadow_blur = 8.0;
        paint_rect(x, y, w, h, halo);
    }
    if (c.a < 255) {
        fill(x, y, w, h, color(237, 237, 237, 255), radius);
        checker_cells(x, y, w, h, radius, 6.0, x);
    }
    fill(x, y, w, h, c, radius);
    outline(x, y, w, h, ink_a(0.16), radius);
}
float64 picker_side(float64 avail, bool alpha, bool& orb) {
    float64 bars = (alpha ? 2.0 : 1.0) * 32.0;
    float64 side = avail - bars;
    if (side > 220.0) side = 220.0;
    if (side < 80.0) side = 80.0;
    side = floor(side);
    orb = avail >= side + bars + 6.0 + 84.0;
    return side;
}
bool picker_body(uint64 id, float64 x, float64 y, float64 avail, color& value, bool alpha, bool popup) {
    bool orb = false;
    float64 S = picker_side(avail, alpha, orb);
    x = floor(x + 0.5);
    y = floor(y + 0.5);
    float64 h = 0.0, sat = 0.0, v = 0.0;
    rgb_to_hsv(value, h, sat, v);
    float64 ch = sget(kid(id, 1), h), cs = sget(kid(id, 2), sat), cv = sget(kid(id, 3), v);
    if (sget(kid(id, 4), 0.0) < 0.5) { ch = h; cs = sat; cv = v; sset(kid(id, 4), 1.0); }
    else {
        color back = hsv_to_rgb(ch, cs, cv);
        if (back.r != value.r || back.g != value.g || back.b != value.b) {
            if (sat > 0.0001 && v > 0.0001) ch = h;
            if (v > 0.0001) cs = sat;
            cv = v;
        }
    }
    float64 bar = 18.0, over = 4.0, step = 6.0, ends = 9.0, run = S - 18.0, in_sv = 18.0, run_sv = S - 36.0;
    float64 hue_x = x + S + step + over, al_x = hue_x + bar + over + step + over;
    float64 a_now = alpha ? static_cast<float64>(value.a) / 255.0 : 1.0;
    bool changed = false, hot = false, held_sv = false, held_hue = false, held_al = false;
    click_behavior(kid(id, 10), x, y, S, S, hot, held_sv);
    click_behavior(kid(id, 11), hue_x - over, y, bar + over * 2.0, S, hot, held_hue);
    if (alpha) click_behavior(kid(id, 12), al_x - over, y, bar + over * 2.0, S, hot, held_al);
    bool any = held_sv || held_hue || held_al;
    if (any && sget(kid(id, 13), 0.0) < 0.5) {
        int64 slot = static_cast<int64>(sget(kid(id, 14), 0.0)) % 4;
        sset(kid(id, 14), static_cast<float64>(slot + 1));
        sset(kid(id, static_cast<uint64>(20 + slot * 4)), mouse.x - x);
        sset(kid(id, static_cast<uint64>(21 + slot * 4)), mouse.y - y);
        sset(kid(id, static_cast<uint64>(22 + slot * 4)), clock_s);
        sset(kid(id, static_cast<uint64>(23 + slot * 4)), held_sv ? 0.0 : (held_hue ? 1.0 : 2.0));
    }
    sset(kid(id, 13), any ? 1.0 : 0.0);
    if (held_sv) {
        cs = clampf((mouse.x - x - in_sv) / run_sv, 0.0, 1.0);
        cv = 1.0 - clampf((mouse.y - y - in_sv) / run_sv, 0.0, 1.0);
        changed = true;
    }
    if (held_hue) {
        ch = clampf((mouse.y - y - ends) / run, 0.0, 0.9999);
        changed = true;
    }
    if (held_al) {
        a_now = 1.0 - clampf((mouse.y - y - ends) / run, 0.0, 1.0);
        changed = true;
    }
    sset(kid(id, 1), ch);
    sset(kid(id, 2), cs);
    sset(kid(id, 3), cv);
    if (changed) {
        color next = hsv_to_rgb(ch, cs, cv);
        value = color(next.r, next.g, next.b, alpha ? static_cast<uint8>(a_now * 255.0 + 0.5) : value.a);
    }
    float64 sx = spring(kid(id, 40), cs, 0.16, 1.0), vy = spring(kid(id, 41), 1.0 - cv, 0.16, 1.0);
    float64 hy = spring(kid(id, 42), ch, 0.16, 1.0), ay = spring(kid(id, 43), 1.0 - a_now, 0.16, 1.0);
    float64 swell_sv = spring_bouncy(kid(id, 44), held_sv ? 1.0 : 0.0), swell_hue = spring_bouncy(kid(id, 45), held_hue ? 1.0 : 0.0);
    float64 swell_al = spring_bouncy(kid(id, 46), held_al ? 1.0 : 0.0);
    color picked = color(value.r, value.g, value.b, 255), hue = hsv_to_rgb(hy, 1.0, 1.0);
    color white = color(255, 255, 255, 255), black = color(0, 0, 0, 255);
    bool fine = paint_ready();
    float64 x0 = x + in_sv, x1 = x + S - in_sv, y0 = y + in_sv, y1 = y + S - in_sv, rr = theme.rounding;
    if (fine) {
        if (!popup) {
            Style halo = style_solid(picked, rr - 2.0);
            halo.shadow = with_alpha(picked, 0.75);
            halo.shadow_blur = 16.0;
            paint_rect(x + 2.0, y + 2.0, S - 4.0, S - 4.0, halo);
        }
        paint_piece(x, y, in_sv, in_sv, style_solid(white, 0.0), rr, 0.0, 0.0, 0.0);
        paint_piece(x0, y, run_sv, in_sv, style_grad(white, hue, 0.0), 0.0, 0.0, 0.0, 0.0);
        paint_piece(x1, y, in_sv, in_sv, style_solid(hue, 0.0), 0.0, rr, 0.0, 0.0);
        paint_piece(x, y0, in_sv, run_sv, style_grad(white, black, 90.0), 0.0, 0.0, 0.0, 0.0);
        paint_piece(x0, y0, run_sv, run_sv, style_grad(white, hue, 0.0), 0.0, 0.0, 0.0, 0.0);
        paint_piece(x0, y0, run_sv, run_sv, style_grad(color(0, 0, 0, 0), black, 90.0), 0.0, 0.0, 0.0, 0.0);
        paint_piece(x1, y0, in_sv, run_sv, style_grad(hue, black, 90.0), 0.0, 0.0, 0.0, 0.0);
        paint_piece(x, y1, S, in_sv, style_solid(black, 0.0), 0.0, 0.0, rr, rr);
        Style edge = style_solid(color(0, 0, 0, 0), rr);
        edge.stroke = ink_a(0.12);
        edge.stroke_w = 1.0;
        paint_rect(x, y, S, S, edge);
    } else {
        fill(x, y, S, S, hue, 0.0);
        int64 across = ramp_texture(false), down = ramp_texture(true);
        if (across != 0) render::draw_texture(across, 0, vec2(x, y), vec2(S, S), faded(white));
        if (down != 0) render::draw_texture(down, 0, vec2(x, y), vec2(S, S), faded(black));
        outline(x, y, S, S, ink_a(0.12), 0.0);
    }
    if (fine) {
        paint_piece(hue_x, y, bar, ends, style_solid(hsv_to_rgb(0.0, 1.0, 1.0), 0.0), ends, ends, 0.0, 0.0);
        float64 from = y + ends;
        for (int64 i = 0; i < 6; i += 1) {
            float64 a = static_cast<float64>(i) / 6.0, z = static_cast<float64>(i + 1) / 6.0;
            float64 to = i == 5 ? y + S - ends : floor(y + ends + run * z + 0.5);
            paint_piece(hue_x, from, bar, to - from, style_grad(hsv_to_rgb(a, 1.0, 1.0), hsv_to_rgb(z > 0.9999 ? 0.9999 : z, 1.0, 1.0), 90.0), 0.0, 0.0, 0.0, 0.0);
            from = to;
        }
        paint_piece(hue_x, y + S - ends, bar, ends, style_solid(hsv_to_rgb(0.9999, 1.0, 1.0), 0.0), 0.0, 0.0, ends, ends);
    } else {
        for (int64 i = 0; i < 48; i += 1)
            fill(hue_x, y + S * static_cast<float64>(i) / 48.0, bar, S / 48.0 + 1.0, hsv_to_rgb((static_cast<float64>(i) + 0.5) / 48.0, 1.0, 1.0), 0.0);
    }
    if (alpha) {
        fill(al_x, y, bar, S, color(237, 237, 237, 255), ends);
        checker_cells(al_x, y, bar, S, ends, 5.0, al_x);
        if (fine) {
            paint_piece(al_x, y, bar, ends, style_solid(picked, 0.0), ends, ends, 0.0, 0.0);
            paint_piece(al_x, y + ends, bar, S - ends * 2.0, style_grad(picked, with_alpha(picked, 0.0), 90.0), 0.0, 0.0, 0.0, 0.0);
        } else fill(al_x, y, bar, S * 0.5, with_alpha(picked, 0.7), ends);
        outline(al_x, y, bar, S, ink_a(0.12), ends);
    }
    for (int64 slot = 0; slot < 4; slot += 1) {
        float64 born = sget(kid(id, static_cast<uint64>(22 + slot * 4)), -10.0), age = (clock_s - born) / 0.7;
        if (age < 0.0 || age >= 1.0) continue;
        float64 where = sget(kid(id, static_cast<uint64>(23 + slot * 4)), 0.0);
        float64 cx = where < 0.5 ? x : (where < 1.5 ? hue_x : al_x), cw = where < 0.5 ? S : bar;
        if (!clip_begin(cx, y, cw, S, !popup)) continue;
        float64 ease = 1.0 - (1.0 - age) * (1.0 - age) * (1.0 - age);
        vec2 at = vec2(x + sget(kid(id, static_cast<uint64>(20 + slot * 4)), 0.0), y + sget(kid(id, static_cast<uint64>(21 + slot * 4)), 0.0));
        circle(at, 6.0 + 64.0 * ease, with_alpha(white, 0.85 * (1.0 - age) * (1.0 - age)), 2.0 * (1.0 - age) + 0.5, false);
        render::clip_pop();
    }
    float64 sw = clampf(swell_sv, 0.0, 1.3), R = 11.0 + 7.0 * sw;
    float64 kx = x + in_sv + run_sv * sx, ky = y + in_sv + run_sv * vy;
    Style knob = style_solid(hsv_to_rgb(hy, clampf(sx, 0.0, 1.0), 1.0 - clampf(vy, 0.0, 1.0)), R);
    knob.stroke = with_alpha(white, 0.92);
    knob.stroke_w = 1.5;
    knob.shadow = with_alpha(black, 0.32 + 0.12 * clampf(sw, 0.0, 1.0));
    knob.shadow_blur = 8.0 + 10.0 * sw;
    knob.shadow_y = 2.0 + 5.0 * sw;
    paint_rect(kx - R, ky - R, R * 2.0, R * 2.0, knob);
    for (int64 which = 0; which < (alpha ? 2 : 1); which += 1) {
        float64 bx = which == 0 ? hue_x : al_x, at = which == 0 ? hy : ay, swell = clampf(which == 0 ? swell_hue : swell_al, 0.0, 1.3);
        float64 by = y + ends + run * at, half = 6.0 + 4.0 * swell;
        color under = which == 0 ? hue : mix(color(213, 213, 213, 255), picked, 1.0 - clampf(ay, 0.0, 1.0));
        Style lens = style_solid(under, half);
        lens.stroke = with_alpha(white, 0.92);
        lens.stroke_w = 1.5;
        lens.shadow = with_alpha(black, 0.32 + 0.12 * clampf(swell, 0.0, 1.0));
        lens.shadow_blur = 8.0 + 10.0 * swell;
        lens.shadow_y = 2.0 + 5.0 * swell;
        paint_rect(bx - over - 2.0 * swell, by - half, bar + (over + 2.0 * swell) * 2.0, half * 2.0, lens);
    }
    if (orb) {
        float64 lean = swell_sv > swell_hue ? swell_sv : swell_hue;
        if (alpha && swell_al > lean) lean = swell_al;
        float64 orr = 42.0 * (1.0 + 0.04 * lean);
        float64 ocx = floor((alpha ? al_x : hue_x) + bar + over + step + 42.0 + 0.5), ocy = y + 42.0;
        color shown = color(value.r, value.g, value.b, static_cast<uint8>(a_now * 255.0 + 0.5));
        if (fine) {
            Style halo = style_solid(picked, orr - 2.0);
            halo.shadow = with_alpha(picked, 0.7);
            halo.shadow_blur = 14.0;
            paint_rect(ocx - orr + 2.0, ocy - orr + 2.0, orr * 2.0 - 4.0, orr * 2.0 - 4.0, halo);
            halo.shadow = with_alpha(black, 0.3);
            halo.shadow_y = 5.0;
            paint_rect(ocx - orr + 2.0, ocy - orr + 2.0, orr * 2.0 - 4.0, orr * 2.0 - 4.0, halo);
            paint_piece(ocx - orr, ocy - orr, orr, orr * 2.0, style_solid(picked, 0.0), orr, 0.0, 0.0, orr);
            if (shown.a < 255) {
                paint_piece(ocx, ocy - orr, orr, orr * 2.0, style_solid(color(237, 237, 237, 255), 0.0), 0.0, orr, orr, 0.0);
                checker_cells(ocx - orr, ocy - orr, orr * 2.0, orr * 2.0, orr, 7.0, ocx);
            }
            paint_piece(ocx, ocy - orr, orr, orr * 2.0, style_solid(shown, 0.0), 0.0, orr, orr, 0.0);
            Style rim = style_solid(color(0, 0, 0, 0), orr);
            rim.stroke = with_alpha(white, 0.35);
            rim.stroke_w = 1.0;
            paint_rect(ocx - orr, ocy - orr, orr * 2.0, orr * 2.0, rim);
        } else {
            circle(vec2(ocx, ocy), orr, picked, 1.0, true);
            circle(vec2(ocx, ocy), orr, ink_a(0.2), 1.0, false);
        }
        std::string code = hex_text(shown, shown.a < 255);
        float64 th = render::get_text_size(font, "Ag", 13.0).y, ty = ocy + 42.0 + 22.0;
        text_px(code, ocx - render::get_text_size(font, code, 13.0).x * 0.5, ty - th * 0.5, ink_a(0.9), 13.0);
        const std::string names[3] = {"R", "G", "B"};
        int64 parts[3] = {static_cast<int64>(value.r), static_cast<int64>(value.g), static_cast<int64>(value.b)};
        for (uint64 i = 0; i < 3; i += 1) {
            ty += 20.0;
            std::string number = std::to_string(parts[i]);
            float64 nw = render::get_text_size(font, "000", 12.5).x, lw = render::get_text_size(font, "R ", 12.5).x;
            float64 left = ocx - (lw + nw) * 0.5;
            text_px(names[i], left, ty - th * 0.5, ink_a(0.55), 12.5);
            text_px(number, left + lw + nw - render::get_text_size(font, number, 12.5).x, ty - th * 0.5, ink_a(0.55), 12.5);
        }
    }
    return changed;
}
bool color_picker(const std::string& label_text, color& value, bool alpha = true) {
    uint64 id = widget_id(label_text);
    float64 x = cur_x + 12.0, y = cur_y, avail = cur_w - 12.0;
    bool orb = false;
    float64 S = picker_side(avail, alpha, orb);
    row_pending = false;
    cur_y += S + theme.gap;
    if (y > clip_bottom || y + S < clip_top) return false;
    return picker_body(id, x, y, avail, value, alpha, false);
}
std::string hex_buf = "";
uint64 hex_owner = 0;
bool pick_alpha = false;
bool color_edit(const std::string& label_text, color& value, bool alpha = false) {
    uint64 id = widget_id(label_text);
    if (!row_pending && visible(label_text).size() != 0) row(label_text, "");
    float64 x, y, w, h;
    if (!take_control(156.0, x, y, w, h)) { w = 156.0; h = 30.0; place(w, h, x, y); }
    bool changed = false;
    color before = value;
    bool is_open = popup_open && popup_kind == 2 && popup_id == id;
    if (is_open && (pick_color.r != value.r || pick_color.g != value.g || pick_color.b != value.b || pick_color.a != value.a))
        value = color(pick_color.r, pick_color.g, pick_color.b, alpha ? pick_color.a : value.a);
    bool hot, held;
    if (click_behavior(id, x, y, 30.0, h, hot, held)) {
        if (is_open) popup_open = false;
        else {
            popup_start(id, 2, x, y + h + 6.0, 220.0 + (alpha ? 64.0 : 32.0) + 12.0);
            pick_color = alpha ? value : color(value.r, value.g, value.b, 255);
            pick_alpha = alpha;
            sset(kid(id ^ SALT_POP, 4), 0.0);
        }
    }
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), grow = 0.6 * hover;
    draw_swatch(x - grow, y - grow, 30.0 + grow * 2.0, h + grow * 2.0, 6.0, alpha ? value : color(value.r, value.g, value.b, 255), hover);
    uint64 hid = kid(id, 2);
    float64 fx = x + 36.0, fw = w - 36.0;
    std::string code = focus_id == hid && ed_buf_id == hid ? ed_buf : hex_text(value, alpha);
    bool entered = false;
    if (edit_text(hid, fx, y, fw, h, code, EDIT_HEX, "", 6.0, 9, entered)) parse_hex(code, value, alpha);
    if (focus_id == hid) { ed_buf = code; ed_buf_id = hid; }
    if (entered) focus_id = 0;
    changed = value.r != before.r || value.g != before.g || value.b != before.b || value.a != before.a;
    if (changed && is_open) pick_color = alpha ? value : color(value.r, value.g, value.b, 255);
    return changed;
}
bool color_button(const std::string& name, color c, float64 size, bool current) {
    uint64 id = widget_id(name);
    float64 x, y, w, h, radius = 6.0;
    if (!take_control(30.0, x, y, w, h)) {
        w = size > 0.0 ? size : 36.0;
        h = w;
        place(w, h, x, y);
        radius = theme.rounding < h * 0.5 ? theme.rounding : h * 0.5;
    }
    bool hot, held;
    bool clicked = click_behavior(id, x, y, w, h, hot, held);
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), press = spring_snappy(kid(id, 1), held ? 1.0 : 0.0);
    float64 on = clampf(spring_bouncy(id ^ SALT_IND, current ? 1.0 : 0.0), 0.0, 1.3);
    float64 grow = w * 0.5 * (0.04 * hover - 0.06 * press);
    draw_swatch(x - grow, y - grow, w + grow * 2.0, h + grow * 2.0, radius, c, hover);
    if (on > 0.02) outline_w(x - 4.0 * on, y - 4.0 * on, w + 8.0 * on, h + 8.0 * on, with_alpha(theme.accent, on), radius + 4.0, 2.0);
    return clicked;
}
void card(float64 x, float64 y, float64 w, float64 h) {
    fill(x, y, w, h, theme.surface, theme.rounding);
    outline(x, y, w, h, with_alpha(theme.text, 0.08), theme.rounding);
}
bool selectable_at(uint64 id, float64 x, float64 y, float64 w, float64 h, const std::string& s, const std::string& icon_name, bool selected) {
    bool hot, held;
    bool clicked = click_behavior(id, x, y, w, h, hot, held);
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), sel = clampf(spring_smooth(id ^ SALT_IND, selected ? 1.0 : 0.0), 0.0, 1.0);
    float64 press = spring_snappy(kid(id, 1), held ? 1.0 : 0.0);
    float64 shade = 0.045 * hover + 0.07 * sel + 0.03 * press;
    if (shade > 0.002) fill(x, y, w, h, ink_a(shade), theme.rounding < h * 0.5 ? theme.rounding : h * 0.5);
    if (sel > 0.004) fill(x + 4.0, y + h * 0.5 - 8.0 * sel, 2.5, 16.0 * sel, theme.accent, 1.25);
    float64 tx = x + 12.0;
    if (icon_name.size() != 0) {
        icon(icon_name, tx + 9.0, y + h * 0.5, 18.0, mix(ink_a(0.6 + 0.3 * hover), theme.accent, sel));
        tx += 28.0;
    }
    text_in_row(s, tx, y, h, ink_a(0.80 + 0.15 * (sel > hover ? sel : hover)));
    return clicked;
}
bool list_box(const std::string& label_text, const std::vector<std::string>& items, int64& index, int64 rows) {
    uint64 id = widget_id(label_text);
    float64 item = 34.0, pitch = 40.0, h = 6.0 + static_cast<float64>(rows) * pitch, x = cur_x, w = cur_w, y = cur_y;
    cur_y += h + theme.gap;
    row_pending = false;
    fill(x, y, w, h, ink_a(0.03), 18.0);
    outline(x, y, w, h, ink_a(0.08), 18.0);
    float64 content = 6.0 + static_cast<float64>(items.size()) * pitch;
    float64 max_scroll = content > h ? content - h : 0.0, target = sget(id ^ SALT_SCROLL, 0.0);
    if (max_scroll > 0.0 && scroll_delta != 0.0 && hovered(x, y, w, h)) {
        target -= scroll_delta * pitch;
        scroll_delta = 0.0;
    }
    target = clampf(target, 0.0, max_scroll);
    sset(id ^ SALT_SCROLL, target);
    float64 scroll = floor(spring_snappy(kid(id, 1), target) + 0.5);
    float64 saved_top = clip_top, saved_bottom = clip_bottom;
    bool changed = false;
    if (!clip_begin(x, y + 1.0, w, h - 2.0, true)) return false;
    if (y + 1.0 > clip_top) clip_top = y + 1.0;
    if (y + h - 1.0 < clip_bottom) clip_bottom = y + h - 1.0;
    for (uint64 i = 0; i < items.size(); i += 1) {
        float64 iy = y + 6.0 + static_cast<float64>(i) * pitch - scroll;
        if (iy + item < clip_top || iy > clip_bottom) continue;
        if (selectable_at(id ^ ((i + 1) * GOLDEN), x + 6.0, iy, w - 12.0, item, items[i], "", index == static_cast<int64>(i)) && index != static_cast<int64>(i)) {
            index = static_cast<int64>(i);
            changed = true;
        }
    }
    render::clip_pop();
    clip_top = saved_top;
    clip_bottom = saved_bottom;
    if (max_scroll > 0.0) {
        float64 bar_h = (h - 24.0) * h / content;
        if (bar_h < 20.0) bar_h = 20.0;
        fill(x + w - 5.0, y + 12.0 + (h - 24.0 - bar_h) * (scroll / max_scroll), 3.0, bar_h, ink_a(0.20), 1.5);
    }
    return changed;
}
uint64 table_id = 0;
std::vector<float64> table_xs, table_ws;
float64 table_x = 0, table_w = 0, table_top = 0, table_row_y = 0, table_y = 0;
int64 table_col = 0, table_rows = 0, table_sort = -1, table_last_rows = 0;
bool table_changed = false, table_asc = true;
bool begin_table(const std::string& name, const std::vector<std::string>& columns, const std::vector<float64>& weights) {
    uint64 n = columns.size();
    if (n == 0) return false;
    table_id = widget_id(name);
    row_pending = false;
    float64 x = cur_x, w = cur_w, y = cur_y, head = 36.0;
    std::vector<float64> ws;
    float64 total = 0.0;
    for (uint64 i = 0; i < n; i += 1) {
        float64 wv = sget(table_id ^ ((i + 1) * GOLDEN) ^ SALT_W, i < weights.size() ? weights[i] : 1.0);
        ws.push_back(wv);
        total += wv;
    }
    std::vector<float64> border_lit;
    float64 at = x;
    for (uint64 i = 0; i + 1 < n; i += 1) {
        float64 left = at;
        at += w * ws[i] / total;
        float64 right = at + w * ws[i + 1] / total;
        uint64 grip = table_id ^ ((i + 1) * GOLDEN) ^ SALT_CLOSE;
        bool hot, held;
        click_behavior(grip, at - 5.0, y + 6.0, 10.0, head - 12.0, hot, held);
        if (held) {
            float64 nx = clampf(mouse.x, left + 48.0, right - 48.0);
            if (right - left > 96.0) {
                ws[i] = (nx - left) / w * total;
                ws[i + 1] = (right - nx) / w * total;
                sset(table_id ^ ((i + 1) * GOLDEN) ^ SALT_W, ws[i]);
                sset(table_id ^ ((i + 2) * GOLDEN) ^ SALT_W, ws[i + 1]);
                at = nx;
            }
        }
        border_lit.push_back(spring_snappy(grip, held || hot ? 1.0 : 0.0));
    }
    table_xs.clear();
    table_ws.clear();
    at = x;
    for (uint64 i = 0; i < n; i += 1) {
        float64 cw = w * ws[i] / total;
        table_xs.push_back(at);
        table_ws.push_back(cw);
        at += cw;
    }
    table_sort = static_cast<int64>(sget(table_id ^ SALT_K, -1.0));
    table_asc = sget(table_id ^ SALT_PREV, 1.0) > 0.5;
    table_changed = false;
    float64 small = 13.0, th = render::get_text_size(font, "Ag", small).y;
    for (uint64 i = 0; i < n; i += 1) {
        uint64 cell = table_id ^ ((i + 1) * GOLDEN);
        bool hot, held;
        if (click_behavior(cell, table_xs[i], y, table_ws[i], head, hot, held)) {
            if (table_sort == static_cast<int64>(i)) table_asc = !table_asc;
            else { table_sort = static_cast<int64>(i); table_asc = true; }
            sset(table_id ^ SALT_K, static_cast<float64>(table_sort));
            sset(table_id ^ SALT_PREV, table_asc ? 1.0 : 0.0);
            table_changed = true;
        }
        float64 hover = spring_snappy(cell, hot ? 1.0 : 0.0), press = spring_snappy(kid(cell, 3), held ? 1.0 : 0.0);
        float64 on = clampf(spring_smooth(kid(cell, 1), table_sort == static_cast<int64>(i) ? 1.0 : 0.0), 0.0, 1.0);
        if (hover + press > 0.004) fill(table_xs[i] + 3.0, y + 4.0, table_ws[i] - 6.0, head - 8.0, ink_a(0.04 * hover + 0.03 * press), 6.0);
        float64 lw = render::get_text_size(font, columns[i], small).x;
        if (lw > table_ws[i] - 40.0) lw = table_ws[i] - 40.0;
        text_px(columns[i], table_xs[i] + 12.0, y + (head - th) * 0.5, mix(ink_a(0.55 + 0.2 * hover), ink_a(0.92), on), small);
        if (on > 0.004) icon(table_asc ? "chevron-up" : "chevron-down", table_xs[i] + 12.0 + lw + 12.0, y + head * 0.5, 14.0, with_alpha(theme.accent, on));
    }
    for (uint64 i = 0; i + 1 < n; i += 1) {
        float64 lit = border_lit[i], bx = floor(table_xs[i + 1] + 0.5);
        fill(bx, y + 10.0 - 3.0 * lit, 1.0 + lit, head - 20.0 + 6.0 * lit, mix(ink_a(0.10), theme.accent, lit), 0.0);
    }
    fill(x + 12.0, y + head, w - 24.0, 1.0, ink_a(0.10), 0.0);
    table_x = x;
    table_w = w;
    table_top = y;
    table_last_rows = static_cast<int64>(sget(table_id ^ SALT_CONTENT, 0.0));
    table_rows = 0;
    table_col = 0;
    table_y = head + 2.0;
    cur_y = y + table_y;
    table_row_y = cur_y;
    return true;
}
bool table_sort_changed() { return table_changed; }
int64 table_sort_column() { return table_sort; }
bool table_sort_ascending() { return table_asc; }
void table_row_key(int64 key) {
    float64 h = 34.0, top = table_y;
    if (key >= 0) top = spring_smooth(table_id ^ (static_cast<uint64>(key + 1) * GOLDEN) ^ SALT_HUE, table_y);
    table_y += h;
    cur_y = table_top + table_y;
    table_row_y = floor(table_top + top + 0.5);
    table_col = 0;
    uint64 id = key >= 0 ? table_id ^ (static_cast<uint64>(key + 1) * GOLDEN) ^ SALT_IND : table_id ^ (static_cast<uint64>(table_rows + 1) * GOLDEN) ^ SALT_POP;
    float64 hover = spring_snappy(id, active_id == 0 && hovered(table_x, table_row_y, table_w, h) ? 1.0 : 0.0);
    float64 shade = (table_rows % 2 == 1 ? 0.02 : 0.0) + 0.035 * hover;
    if (shade > 0.002) {
        float64 r = table_rows + 1 == table_last_rows ? theme.rounding : 0.0;
        if (r > 0.0 && paint_ready()) paint_piece(table_x, table_row_y, table_w, h, style_solid(ink_a(shade), 0.0), 0.0, 0.0, r, r);
        else fill(table_x, table_row_y, table_w, h, ink_a(shade), 0.0);
    }
    table_rows += 1;
}
void table_row() { table_row_key(-1); }
void table_cell(const std::string& s, color c) {
    if (table_col < static_cast<int64>(table_xs.size())) {
        uint64 i = static_cast<uint64>(table_col);
        float64 cx = table_xs[i] + 12.0, cw = table_ws[i] - 18.0;
        if (text_size(s).x <= cw) text_in_row(s, cx, table_row_y, 34.0, c);
        else if (clip_begin(cx - 2.0, table_row_y, cw + 4.0, 34.0, true)) {
            text_in_row(s, cx, table_row_y, 34.0, c);
            render::clip_pop();
        }
    }
    table_col += 1;
}
void end_table() {
    sset(table_id ^ SALT_CONTENT, static_cast<float64>(table_rows));
    outline(table_x, table_top, table_w, table_y, ink_a(0.08), theme.rounding);
    cur_y = table_top + table_y + theme.gap;
}
const uint64 SALT_PLOT = 0x6b2f9d1c53e8a047ULL, SALT_LAST = 0x35c8e1a94f7b2d60ULL;
void plot_pill(float64 cx, float64 cy, float64 left, float64 right, float64 v) {
    std::string shown = format_number(v, 2);
    vec2 size = render::get_text_size(font, shown, 12.0);
    float64 bw = size.x + 14.0;
    cx = clampf(cx, left + bw * 0.5, right - bw * 0.5);
    Style pill = style_solid(theme.accent, 6.0);
    pill.shadow = color(0, 0, 0, 64);
    pill.shadow_blur = 8.0;
    pill.shadow_y = 2.0;
    paint_rect(floor(cx - bw * 0.5 + 0.5), floor(cy - 10.0 + 0.5), bw, 20.0, pill);
    text_px(shown, cx - size.x * 0.5, cy - size.y * 0.5, theme.accent_text, 12.0);
}
void plot_common(uint64 id, bool bars, const std::vector<float64>& values, float64 height, float64 lo_in, float64 hi_in) {
    float64 x = cur_x, y = cur_y, w = cur_w;
    cur_y += height + theme.gap;
    row_pending = false;
    int64 n = static_cast<int64>(values.size());
    bool fresh = static_cast<int64>(sget(id ^ SALT_K, -1.0)) != n;
    float64 scroll = sget(kid(id, 70), 0.0);
    if (fresh) {
        for (int64 i = 0; i < n; i += 1) {
            sset(id ^ (static_cast<uint64>(i + 1) * GOLDEN) ^ SALT_PLOT, values[static_cast<uint64>(i)]);
            sset(id ^ (static_cast<uint64>(i + 1) * GOLDEN) ^ SALT_LAST, values[static_cast<uint64>(i)]);
        }
        sset(id ^ SALT_PLOT, n > 0 ? values[0] : 0.0);
        sset(id ^ SALT_K, static_cast<float64>(n));
        scroll = 0.0;
    } else {
        bool same = true, shifted = n > 2 && !bars;
        for (int64 i = 0; i < n; i += 1) {
            float64 was = sget(id ^ (static_cast<uint64>(i + 1) * GOLDEN) ^ SALT_LAST, 0.0);
            if (was != values[static_cast<uint64>(i)]) same = false;
            if (i + 1 < n && values[static_cast<uint64>(i)] != sget(id ^ (static_cast<uint64>(i + 2) * GOLDEN) ^ SALT_LAST, 0.0)) shifted = false;
        }
        if (!same) {
            if (shifted) {
                sset(id ^ SALT_PLOT, sget(id ^ GOLDEN ^ SALT_PLOT, 0.0));
                for (int64 i = 0; i + 1 < n; i += 1)
                    sset(id ^ (static_cast<uint64>(i + 1) * GOLDEN) ^ SALT_PLOT, sget(id ^ (static_cast<uint64>(i + 2) * GOLDEN) ^ SALT_PLOT, 0.0));
                sset(id ^ (static_cast<uint64>(n) * GOLDEN) ^ SALT_PLOT, values[static_cast<uint64>(n - 1)]);
                scroll = scroll + 1.0 < 3.0 ? scroll + 1.0 : 3.0;
                float64 last_shift = sget(kid(id, 75), -1.0);
                if (last_shift >= 0.0) {
                    float64 rate = 1.0 / clampf(clock_s - last_shift, 0.03, 2.0), old = sget(kid(id, 76), 0.0);
                    sset(kid(id, 76), old > 0.0 ? (old + rate) * 0.5 : rate);
                }
                sset(kid(id, 75), clock_s);
            }
            for (int64 i = 0; i < n; i += 1) sset(id ^ (static_cast<uint64>(i + 1) * GOLDEN) ^ SALT_LAST, values[static_cast<uint64>(i)]);
        }
    }
    if (scroll > 0.0) {
        float64 rate = sget(kid(id, 76), 0.0);
        scroll -= (rate > 0.0 ? rate : 4.0) * (scroll > 1.0 ? scroll : 1.0) * dt;
        if (scroll < 0.0) scroll = 0.0;
    }
    sset(kid(id, 70), scroll);
    float64 k = 1.0 - exp(-dt / 0.09), lo = 1e30, hi = -1e30;
    std::vector<float64> shown;
    for (int64 i = 0; i < n; i += 1) {
        uint64 key = id ^ (static_cast<uint64>(i + 1) * GOLDEN) ^ SALT_PLOT;
        float64 v = sget(key, values[static_cast<uint64>(i)]);
        v += (values[static_cast<uint64>(i)] - v) * k;
        sset(key, v);
        shown.push_back(v);
        if (values[static_cast<uint64>(i)] < lo) lo = values[static_cast<uint64>(i)];
        if (values[static_cast<uint64>(i)] > hi) hi = values[static_cast<uint64>(i)];
    }
    if (n == 0) { lo = 0.0; hi = 1.0; }
    if (hi_in > lo_in) { lo = lo_in; hi = hi_in; }
    else {
        float64 pad = (hi - lo) * 0.1;
        if (pad < 0.001) pad = 0.001;
        if (!bars) lo -= pad;
        else if (lo > 0.0) lo = 0.0;
        hi += pad;
    }
    float64 L = spring_smooth(kid(id, 71), lo), H = spring_smooth(kid(id, 72), hi);
    if (H < L + 0.000001) H = L + 0.000001;
    fill(x, y, w, height, ink_a(0.03), 18.0);
    outline(x, y, w, height, ink_a(0.08), 18.0);
    float64 ix = x + 14.0, iy = y + 16.0, iw = w - 28.0, ih = height - 30.0;
    for (int64 i = 0; i <= 2; i += 1) fill(ix, floor(iy + ih * static_cast<float64>(i) / 2.0 + 0.5), iw, 1.0, ink_a(0.05), 0.0);
    float64 th = render::get_text_size(font, "0", 11.0).y;
    text_px(format_number(H, 2), ix + 2.0, iy - 7.0 - th * 0.5, ink_a(0.36), 11.0);
    text_px(format_number(L, 2), ix + 2.0, iy + ih - 7.0 - th * 0.5, ink_a(0.36), 11.0);
    if (n <= 0) return;
    bool over = active_id == 0 && hovered(x, y, w, height);
    float64 hs = clampf(spring_snappy(kid(id, 73), over ? 1.0 : 0.0), 0.0, 1.0);
    float64 base_alpha = global_alpha;
    if (!bars) {
        float64 step = iw / static_cast<float64>(n > 1 ? n - 1 : 1);
        std::vector<float64> px, py;
        for (int64 j = -1; j < n; j += 1) {
            float64 at = n > 1 ? ix + step * (static_cast<float64>(j) + scroll) : ix + iw * 0.5;
            if (at < ix - step || at > ix + iw + step) continue;
            float64 v = j < 0 ? sget(id ^ SALT_PLOT, shown[0]) : shown[static_cast<uint64>(j)];
            px.push_back(at);
            py.push_back(iy + ih - (v - L) / (H - L) * ih);
        }
        uint64 m = px.size();
        if (m >= 2) {
            int64 bands = 5;
            for (int64 b = 0; b < bands; b += 1) {
                float64 by = iy + ih * static_cast<float64>(b) / static_cast<float64>(bands), bh = ih / static_cast<float64>(bands);
                if (!clip_begin(ix, by, iw, bh + 0.5, true)) continue;
                color shade = faded(with_alpha(theme.accent, 0.30 * (1.0 - (static_cast<float64>(b) + 0.5) / static_cast<float64>(bands))));
                for (uint64 i = 0; i + 1 < m; i += 1) {
                    float64 topmost = py[i] < py[i + 1] ? py[i] : py[i + 1];
                    if (topmost > by + bh) continue;
                    std::vector<float32> quad;
                    poly_point(quad, px[i], py[i]);
                    poly_point(quad, px[i + 1], py[i + 1]);
                    poly_point(quad, px[i + 1], iy + ih);
                    poly_point(quad, px[i], iy + ih);
                    render::draw_polygon(quad, shade, 1.0, true);
                }
                render::clip_pop();
            }
            if (clip_begin(ix, y, iw, height, true)) {
                for (int64 pass = 0; pass < 2; pass += 1) {
                    color c = pass == 0 ? with_alpha(theme.accent, 0.14) : theme.accent;
                    float64 thick = pass == 0 ? 6.0 : 2.0;
                    vec2 prev = vec2(px[0], py[0]);
                    for (uint64 i = 0; i + 1 < m; i += 1) {
                        uint64 a = i == 0 ? 0 : i - 1, d = i + 2 < m ? i + 2 : m - 1;
                        for (int64 q = 1; q <= 4; q += 1) {
                            float64 t = static_cast<float64>(q) / 4.0, t2 = t * t, t3 = t2 * t;
                            float64 qy = 0.5 * ((2.0 * py[i]) + (py[i + 1] - py[a]) * t + (2.0 * py[a] - 5.0 * py[i] + 4.0 * py[i + 1] - py[d]) * t2 + (3.0 * py[i] - py[a] - 3.0 * py[i + 1] + py[d]) * t3);
                            vec2 p = vec2(px[i] + (px[i + 1] - px[i]) * t, qy);
                            line(prev, p, c, thick);
                            prev = p;
                        }
                    }
                }
                render::clip_pop();
            }
        }
        if (over) {
            float64 entry = clampf(floor((mouse.x - ix) / step - scroll + 0.5), 0.0, static_cast<float64>(n - 1));
            if (hs < 0.05) spring_reset(kid(id, 74), entry);
            sset(kid(id, 77), entry);
        }
        float64 fj = clampf(spring(kid(id, 74), sget(kid(id, 77), 0.0), 0.12, 1.0), 0.0, static_cast<float64>(n - 1));
        if (hs > 0.004) {
            uint64 j0 = static_cast<uint64>(floor(fj)), j1 = j0 + 1 < static_cast<uint64>(n) ? j0 + 1 : j0;
            float64 v = shown[j0] + (shown[j1] - shown[j0]) * (fj - floor(fj));
            vec2 at = vec2(n > 1 ? ix + step * (fj + scroll) : ix + iw * 0.5, iy + ih - (v - L) / (H - L) * ih);
            global_alpha = base_alpha * hs;
            fill(floor(at.x + 0.5), iy, 1.0, ih, ink_a(0.18), 0.0);
            circle(at, 5.0, with_alpha(theme.raised, 1.0), 1.0, true);
            circle(at, 3.5, theme.accent, 1.0, true);
            plot_pill(at.x, at.y - 22.0 > y + 12.0 ? at.y - 22.0 : y + 12.0, ix, ix + iw, v);
            global_alpha = base_alpha;
        }
        return;
    }
    float64 slot = iw / static_cast<float64>(n), gap = slot * 0.25 < 6.0 ? slot * 0.25 : 6.0;
    int64 hover_index = -1;
    if (over) {
        hover_index = static_cast<int64>(clampf((mouse.x - ix) / iw, 0.0, 0.9999) * static_cast<float64>(n));
        sset(kid(id, 77), static_cast<float64>(hover_index));
    }
    float64 zero = L > 0.0 ? L : 0.0, base = iy + ih - (zero - L) / (H - L) * ih;
    for (int64 i = 0; i < n; i += 1) {
        float64 x0 = ix + slot * static_cast<float64>(i) + gap * 0.5, bw = slot - gap;
        float64 yv = iy + ih - (shown[static_cast<uint64>(i)] - L) / (H - L) * ih;
        float64 lit = spring_snappy(id ^ (static_cast<uint64>(i + 1) * GOLDEN), i == hover_index ? 1.0 : 0.0);
        float64 top = yv < base - 1.0 ? yv : base - 1.0, r = bw * 0.5 < 4.0 ? bw * 0.5 : 4.0;
        Style st = style_grad(mix(theme.accent, theme.accent2, 0.35 * lit), with_alpha(theme.accent, 0.55 + 0.25 * lit), 90.0);
        paint_piece(floor(x0 + 0.5), top, floor(bw + 0.5), base - top, st, r, r, 0.0, 0.0);
    }
    if (hs > 0.004) {
        int64 hi_index = static_cast<int64>(sget(kid(id, 77), 0.0));
        if (hi_index >= 0 && hi_index < n) {
            float64 v = shown[static_cast<uint64>(hi_index)], yv = iy + ih - (v - L) / (H - L) * ih;
            global_alpha = base_alpha * hs;
            plot_pill(ix + slot * (static_cast<float64>(hi_index) + 0.5), yv - 16.0 > y + 12.0 ? yv - 16.0 : y + 12.0, ix, ix + iw, v);
            global_alpha = base_alpha;
        }
    }
}
void plot_lines(const std::string& name, const std::vector<float64>& values, float64 height, float64 lo, float64 hi) {
    plot_common(widget_id(name), false, values, height > 0.0 ? height : 150.0, lo, hi);
}
void plot_bars(const std::string& name, const std::vector<float64>& values, float64 height, float64 lo, float64 hi) {
    plot_common(widget_id(name), true, values, height > 0.0 ? height : 150.0, lo, hi);
}
const std::string THEME_NOTES[8] = {"Monochrome, after hours", "Monochrome, daylight", "Green phosphor", "Magenta and cyan", "Retro terminal", "Cold blue", "Red alert", "Violet and teal"};
bool theme_card(int64 index, bool current, float64 w, float64 h) {
    if (index < 0 || index >= THEME_COUNT) return false;
    uint64 id = hash("##theme-card", win_id) ^ (static_cast<uint64>(index + 1) * GOLDEN);
    float64 x, y;
    place(w, h, x, y);
    bool hot, held;
    bool clicked = click_behavior(id, x, y, w, h, hot, held);
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0), on = clampf(spring_bouncy(id ^ SALT_IND, current ? 1.0 : 0.0), 0.0, 1.3);
    uint64 at = static_cast<uint64>(index) * 8;
    color canvas = hex_color(THEME_HEX[at]), raised = hex_color(THEME_HEX[at + 3]), ink = hex_color(THEME_HEX[at + 4]);
    color accent = hex_color(THEME_HEX[at + 5]), accent2 = hex_color(THEME_HEX[at + 7]);
    fill(x, y, w, h, canvas, 16.0);
    outline(x, y, w, h, with_alpha(ink, 0.10), 16.0);
    float64 wx = x + 12.0, wy = y + 12.0 - 2.0 * hover, ww = w - 24.0, wh = 52.0;
    fill(wx, wy, ww, wh, raised, 10.0);
    outline(wx, wy, ww, wh, with_alpha(ink, 0.08), 10.0);
    fill(wx + 12.0, wy + 13.0, 54.0, 5.0, with_alpha(ink, 0.45), 2.5);
    fill(wx + 12.0, wy + 26.0, 84.0, 4.0, with_alpha(ink, 0.22), 2.0);
    float64 tx = wx + ww - 42.0;
    fill(tx, wy + 9.0, 30.0, 17.0, accent, 8.5);
    circle(vec2(tx + 21.5, wy + 17.5), 5.5, color(255, 255, 255, 255), 1.0, true);
    float64 sy = wy + 39.0, sw = ww - 24.0;
    fill(wx + 12.0, sy, sw, 2.0, with_alpha(ink, 0.18), 1.0);
    fill(wx + 12.0, sy - 0.5, sw * 0.62, 3.0, accent, 1.5);
    circle(vec2(wx + 12.0 + sw * 0.62, sy + 1.0), 4.0, canvas, 1.0, true);
    circle(vec2(wx + 12.0 + sw * 0.62, sy + 1.0), 4.0, accent, 1.5, false);
    text_px(THEME_NAMES[index], x + 14.0, y + h - 47.0, ink, 15.0);
    text_px(THEME_NOTES[index], x + 14.0, y + h - 26.0, with_alpha(ink, 0.55), 12.5);
    circle(vec2(x + w - 34.0, y + h - 22.0), 7.0, accent, 1.0, true);
    circle(vec2(x + w - 22.0, y + h - 22.0), 7.0, accent2, 1.0, true);
    if (on > 0.02) outline_w(x - 3.0 * on, y - 3.0 * on, w + 6.0 * on, h + 6.0 * on, with_alpha(theme.text, on), 16.0 + 3.0 * on, 2.0);
    return clicked;
}
uint64 modal_drawing = 0;
float64 modal_top = 0;
uint64 modal_key(const std::string& name) { return hash(name, 0x4d4f44414cULL); }
void open_modal(const std::string& name) {
    modal_id = modal_key(name);
    spring_reset(modal_id ^ SALT_SHOWN, 0.0);
    spring_reset(modal_id ^ SALT_K, 0.0);
}
void close_modal() { modal_id = 0; }
bool begin_modal(const std::string& name, float64 w) {
    uint64 id = modal_key(name);
    if (modal_id != id) return false;
    input_blocked = false;
    disabled = false;
    in_window = false;
    row_pending = false;
    same_pending = false;
    float64 shown = clampf(spring(id ^ SALT_SHOWN, 1.0, 0.34, 0.9), 0.0, 1.0);
    float64 h = floor(clampf(spring_smooth(kid(id, 1), sget(id ^ SALT_CONTENT, 180.0)), 120.0, win_h - 80.0) + 0.5);
    global_alpha = 1.0;
    fill(win_x, win_y, win_w, win_h, color(0, 0, 0, static_cast<uint8>(97.0 * shown)), theme.window_rounding);
    global_alpha = shown;
    float64 shake = spring(id ^ SALT_K, 0.0, 0.16, 0.22);
    float64 x = floor(win_x + (win_w - w) * 0.5 + shake + 0.5), y = floor(win_y + (win_h - h) * 0.5 + 14.0 * (1.0 - shown) + 0.5);
    if (mouse_pressed && !in_rect(x, y, w, h) && !popup_open) sset((id ^ SALT_K) ^ SALT_VEL, 700.0);
    float64 grow = 0.03 * (1.0 - shown);
    paint_rect(x + w * grow, y + h * grow, w * (1.0 - grow * 2.0), h * (1.0 - grow * 2.0), popup_style(theme.window_rounding));
    float64 big = 16.5, th = render::get_text_size(font, "Ag", big).y;
    text_px(visible(name), x + 24.0, y + 30.0 - th * 0.5, ink_a(0.95), big);
    modal_drawing = id;
    modal_top = y;
    cur_x = x + 12.0;
    cur_w = w - 36.0;
    cur_y = y + 54.0;
    clip_top = y;
    clip_bottom = y + h;
    return true;
}
void end_modal() {
    sset(modal_drawing ^ SALT_CONTENT, floor(cur_y - theme.gap - modal_top + 18.0 + 0.999));
    global_alpha = 1.0;
    input_blocked = true;
    modal_drawing = 0;
}
std::vector<int64> toast_kind, toast_state;
std::vector<std::string> toast_title, toast_body;
std::vector<float64> toast_left, toast_total;
std::vector<uint64> toast_uid;
uint64 toast_serial = 0;
void notify(int64 kind, const std::string& title, const std::string& body, float64 seconds) {
    toast_serial += 1;
    uint64 uid = (toast_serial * GOLDEN) ^ SALT_TOAST;
    toast_kind.push_back(kind);
    toast_state.push_back(0);
    toast_title.push_back(title);
    toast_body.push_back(body);
    toast_left.push_back(seconds);
    toast_total.push_back(seconds);
    toast_uid.push_back(uid);
    int64 standing = 0;
    for (uint64 i = 0; i < toast_state.size(); i += 1)
        if (toast_state[i] == 0) standing += 1;
    for (uint64 i = 0; i < toast_state.size() && standing > 6; i += 1)
        if (toast_state[i] == 0) { toast_state[i] = 1; standing -= 1; }
}
std::string note_icon(int64 kind) {
    if (kind == NOTE_SUCCESS) return "circle-check";
    if (kind == NOTE_WARNING) return "triangle-alert";
    if (kind == NOTE_ERROR) return "circle-x";
    return "info";
}
std::unordered_map<uint64, float64> ov_store;
std::unordered_map<uint64, int64> ov_tiles;
float64 ov_dt = 0.016, ov_alpha = 1.0;
vec2 ov_mouse;
bool ov_down = false, ov_was_down = false, ov_pressed = false;
float64 ov_spring(uint64 id, float64 target, float64 start, float64 response, float64 damping) {
    uint64 kv = id ^ SALT_ANIM, kvel = id ^ SALT_VEL;
    if (ov_store.count(kv) == 0) { ov_store[kv] = start; ov_store[kvel] = 0.0; }
    float64 x = ov_store[kv] - target, vel = ov_store[kvel];
    if (fabs(x) < 0.0005 && fabs(vel) < 0.0005) { ov_store[kv] = target; ov_store[kvel] = 0.0; return target; }
    float64 w = 6.283185307 / response, nx, nv;
    if (damping >= 1.0) {
        float64 c = vel + w * x, e = exp(-w * ov_dt);
        nx = (x + c * ov_dt) * e;
        nv = (vel - c * w * ov_dt) * e;
    } else {
        float64 a = damping * w, wd = w * sqrt(1.0 - damping * damping), e = exp(-a * ov_dt);
        float64 b = (vel + a * x) / wd, cs = cos(wd * ov_dt), sn = sin(wd * ov_dt);
        nx = e * (x * cs + b * sn);
        nv = e * ((b * wd - a * x) * cs - (a * b + x * wd) * sn);
    }
    ov_store[kv] = target + nx;
    ov_store[kvel] = nv;
    return target + nx;
}
color ov_color(color c) { return color(c.r, c.g, c.b, static_cast<uint8>(c.a * clampf(ov_alpha, 0.0, 1.0))); }
void ov_fill(float64 x, float64 y, float64 w, float64 h, color c, float64 rounding) {
    render::draw_rect_filled(vec2(floor(x + 0.5), floor(y + 0.5)), vec2(w, h), ov_color(c), rounding, 15);
}
void ov_outline(float64 x, float64 y, float64 w, float64 h, color c, float64 rounding) {
    render::draw_rect(vec2(floor(x + 0.5), floor(y + 0.5)), vec2(w, h), ov_color(c), 1.0, rounding, 15);
}
void ov_text(const std::string& s, float64 x, float64 y, color c, float64 px) {
    render::draw_text(s, vec2(floor(x + 0.5), floor(y + 0.5)), ov_color(c), font, 0, color(0, 0, 0, 0), 0.0, px);
}
void ov_icon(const std::string& name, float64 cx, float64 cy, int64 px, color c) {
    int64 index = icon_index(name);
    if (index < 0) return;
    uint64 key = static_cast<uint64>(index) * 4096 + static_cast<uint64>(px);
    if (ov_tiles.count(key) == 0) {
        int64 made = icon_build(index, px, 3);
        ov_tiles[key] = made;
    }
    int64 tile = ov_tiles[key];
    if (tile == 0) return;
    float64 side = static_cast<float64>(px);
    render::draw_texture(tile, 0, vec2(floor(cx - side * 0.5 + 0.5), floor(cy - side * 0.5 + 0.5)), vec2(side, side), ov_color(c));
}
void ov_ring(float64 cx, float64 cy, float64 r, float64 fraction, color c, float64 thickness) {
    fraction = clampf(fraction, 0.0, 1.0);
    if (fraction <= 0.001) return;
    int64 n = static_cast<int64>(32.0 * fraction) + 2;
    float64 sweep = 6.283185307 * fraction;
    vec2 prev = vec2(cx, cy - r);
    for (int64 k = 1; k <= n; k += 1) {
        float64 a = -1.570796327 + sweep * static_cast<float64>(k) / static_cast<float64>(n);
        vec2 p = vec2(cx + cos(a) * r, cy + sin(a) * r);
        render::draw_line(prev, p, ov_color(c), thickness);
        prev = p;
    }
}
void ov_release() {
    for (auto item : ov_tiles)
        if (item.second != 0) render::destroy_texture(item.second);
    ov_tiles.clear();
}
void ov_paint(float64 x, float64 y, float64 w, float64 h, const Style& st) {
    float64 keep = global_alpha;
    global_alpha = clampf(ov_alpha, 0.0, 1.0);
    paint_rect(x, y, w, h, st);
    global_alpha = keep;
}
void ov_text_mid(const std::string& s, float64 x, float64 cy, color c, float64 px) {
    ov_text(s, x, cy - render::get_text_size(font, s, px).y * 0.5, c, px);
}
std::string ov_fit(const std::string& s, float64 max_w, float64 px) {
    if (render::get_text_size(font, s, px).x <= max_w) return s;
    uint64 n = s.size();
    while (n > 1) {
        n -= 1;
        if ((static_cast<uint8>(s[n]) & 0xC0) == 0x80) continue;
        std::string cutted = s.substr(0, n) + "...";
        if (render::get_text_size(font, cutted, px).x <= max_w) return cutted;
    }
    return "...";
}
uint64 toast_drag = 0;
float64 toast_grab = 0.0;
void draw_toasts() {
    if (toast_uid.size() == 0) { toast_drag = 0; return; }
    vec2 view = render::get_view_size();
    float64 w = 400.0, h = 64.0, gap = 10.0, margin = 16.0, travel = w + margin + 32.0, y = margin;
    float64 side = 32.0, ring_outer = 12.0, text_x = 84.0, text_w = w - text_x - (side + ring_outer + 12.0);
    bool any_gone = false, drag_alive = false;
    for (uint64 n = toast_uid.size(); n > 0; n -= 1) {
        uint64 i = n - 1, uid = toast_uid[i];
        bool closing = toast_state[i] != 0, dragging = toast_drag == uid;
        uint64 kx = kid(uid, 2);
        float64 ty = ov_spring(kid(uid, 1), y, y, 0.34, 1.0);
        float64 tx = dragging ? ov_store[kx ^ SALT_ANIM] : ov_spring(kx, closing ? 1.0 : 0.0, 1.0, closing ? 0.22 : 0.42, closing ? 1.0 : 0.72);
        float64 shown = ov_spring(kid(uid, 3), closing ? 0.0 : 1.0, 0.0, closing ? 0.30 : 0.22, 1.0);
        float64 a = clampf(shown, 0.0, 1.0);
        y += (h + gap) * (closing ? a : 1.0);
        if (closing && shown <= 0.002) { toast_state[i] = 2; any_gone = true; continue; }
        float64 x = floor(view.x - margin - w + tx * travel + 0.5), top = floor(ty + 0.5), cy = top + h * 0.5;
        bool over = ov_mouse.x >= x && ov_mouse.x < x + w && ov_mouse.y >= top && ov_mouse.y < top + h;
        float64 ccx = x + w - side;
        bool hot_close = fabs(ov_mouse.x - ccx) <= ring_outer + 2.0 && fabs(ov_mouse.y - cy) <= ring_outer + 2.0;
        if (!closing && toast_drag == 0 && over && !hot_close && ov_pressed) {
            toast_drag = uid;
            toast_grab = ov_mouse.x - tx * travel;
            dragging = true;
        }
        if (dragging) {
            if (ov_down && !closing) {
                float64 dx = ov_mouse.x - toast_grab, nx = (dx >= 0.0 ? dx : dx * 0.3) / travel;
                ov_store[kx ^ SALT_VEL] = ov_dt > 0.0 ? (nx - tx) / ov_dt : 0.0;
                ov_store[kx ^ SALT_ANIM] = nx;
                tx = nx;
                x = floor(view.x - margin - w + tx * travel + 0.5);
                ccx = x + w - side;
                drag_alive = true;
            } else {
                toast_drag = 0;
                dragging = false;
                if (tx * travel > w * 0.3 || ov_store[kx ^ SALT_VEL] * travel > 900.0) { toast_state[i] = 1; closing = true; }
            }
        }
        if (!over && !dragging && !closing) toast_left[i] -= ov_dt;
        if (toast_left[i] <= 0.0 && !closing) { toast_state[i] = 1; closing = true; }
        if (hot_close && ov_pressed && !closing && !dragging) { toast_state[i] = 1; closing = true; }
        ov_alpha = a;
        color kc = note_color(toast_kind[i]);
        Style surface = style_solid(with_alpha(theme.raised, 0.97), 18.0);
        surface.stroke = with_alpha(theme.text, 0.12);
        surface.stroke_w = 1.0;
        surface.shadow = color(0, 0, 0, theme.dark ? 110 : 60);
        surface.shadow_blur = 24.0;
        surface.shadow_y = 8.0;
        ov_paint(x, top, w, h, surface);
        if (paint_ready()) {
            for (int64 k = 0; k < 16; k += 1) {
                float64 sy = top + static_cast<float64>(k) * 4.0, mid = sy + 2.0;
                float64 edge = x + 56.0 - 0.35 * (mid - cy), in = 1.0;
                float64 from_end = mid - top < top + h - mid ? mid - top : top + h - mid;
                if (from_end < 18.0) {
                    float64 q = 18.0 - (from_end - 2.0 > 0.0 ? from_end - 2.0 : 0.0);
                    if (q > 18.0) q = 18.0;
                    in = 18.0 - sqrt(18.0 * 18.0 - q * q) + 1.0;
                }
                float64 left = x + in, solid_end = floor(edge - 16.0);
                if (solid_end > left) ov_paint(left, sy, solid_end - left, 4.0, style_solid(with_alpha(kc, 0.28), 0.0));
                else solid_end = left;
                ov_paint(solid_end, sy, edge + 16.0 - solid_end, 4.0, style_grad(with_alpha(kc, 0.28), with_alpha(kc, 0.0), 0.0));
            }
        } else {
            ov_fill(x + 1.0, top + 1.0, 44.0, h - 2.0, with_alpha(kc, 0.20), 17.0);
            ov_fill(x + 1.0, top + 1.0, 64.0, h - 2.0, with_alpha(kc, 0.10), 17.0);
        }
        ov_icon(note_icon(toast_kind[i]), x + 30.0, cy, 22, kc);
        bool has_body = toast_body[i].size() != 0;
        ov_text_mid(ov_fit(toast_title[i], text_w, 15.5), x + text_x, has_body ? top + 22.0 : cy, with_alpha(theme.text, 0.94), 15.5);
        if (has_body) ov_text_mid(ov_fit(toast_body[i], text_w, 13.5), x + text_x, top + 43.0, with_alpha(theme.text, 0.64), 13.5);
        float64 held = ov_spring(kid(uid, 4), over || dragging ? 1.0 : 0.0, 0.0, 0.22, 1.0);
        float64 hov = ov_spring(kid(uid, 5), hot_close ? 1.0 : 0.0, 0.0, 0.22, 1.0);
        if (hov > 0.004) render::draw_circle(vec2(ccx, cy), ring_outer - 0.5, ov_color(with_alpha(theme.text, 0.08 * hov)), 1.0, true);
        float64 left_share = clampf(toast_left[i] / (toast_total[i] > 0.1 ? toast_total[i] : 0.1), 0.0, 1.0);
        ov_ring(ccx, cy, ring_outer - 1.0, 1.0, with_alpha(theme.text, 0.09), 2.0);
        ov_ring(ccx, cy, ring_outer - 1.0, left_share, with_alpha(kc, 0.70 + 0.30 * held), 2.0);
        ov_icon("x", ccx, cy, 13, with_alpha(theme.text, clampf(0.42 + 0.18 * held + 0.35 * hov, 0.0, 1.0)));
    }
    if (toast_drag != 0 && !drag_alive) toast_drag = 0;
    ov_alpha = 1.0;
    if (!any_gone) return;
    std::vector<int64> kinds, states;
    std::vector<std::string> titles, bodies;
    std::vector<float64> lefts, totals;
    std::vector<uint64> uids;
    for (uint64 i = 0; i < toast_uid.size(); i += 1) {
        if (toast_state[i] == 2) {
            for (uint64 k = 1; k <= 5; k += 1) {
                ov_store.erase(kid(toast_uid[i], k) ^ SALT_ANIM);
                ov_store.erase(kid(toast_uid[i], k) ^ SALT_VEL);
            }
            continue;
        }
        kinds.push_back(toast_kind[i]);
        states.push_back(toast_state[i]);
        titles.push_back(toast_title[i]);
        bodies.push_back(toast_body[i]);
        lefts.push_back(toast_left[i]);
        totals.push_back(toast_total[i]);
        uids.push_back(toast_uid[i]);
    }
    toast_kind = kinds;
    toast_state = states;
    toast_title = titles;
    toast_body = bodies;
    toast_left = lefts;
    toast_total = totals;
    toast_uid = uids;
}
std::string mark_name = "", mark_text = "";
bool mark_on = false, mark_fps = false;
float64 overlay_fps = 60.0;
float64 utc_offset_hours = 0.0;
float64 frame_ms = 0.0;
float64 mark_fps_shown = 0.0, mark_ms_shown = 0.0, mark_ms_sum = 0.0, mark_held = 1.0;
int64 mark_ms_count = 0, mark_corner = 0;
bool mark_dragging = false;
float64 mark_grab_x = 0.0, mark_grab_y = 0.0;
const uint64 SALT_MARK = 0x2f6b9d41c85e37a9ULL;
void watermark(const std::string& name, const std::string& info, bool show_fps) {
    mark_name = name;
    mark_text = info;
    mark_fps = show_fps;
    mark_on = true;
}
void watermark_hide() { mark_on = false; }
std::string two_digits(int64 v) { return (v < 10 ? "0" : "") + std::to_string(v); }
float64 mark_divider(float64 x, float64 cy) {
    ov_fill(x + 12.0, cy - 7.0, 1.0, 14.0, with_alpha(theme.text, 0.14), 0.0);
    return x + 25.0;
}
void draw_watermark() {
    if (!mark_on) return;
    vec2 view = render::get_view_size();
    mark_ms_sum += frame_ms;
    mark_ms_count += 1;
    mark_held += ov_dt;
    if (mark_held >= 0.5) {
        mark_fps_shown = overlay_fps;
        mark_ms_shown = mark_ms_sum / static_cast<float64>(mark_ms_count);
        mark_ms_sum = 0.0;
        mark_ms_count = 0;
        mark_held = 0.0;
    }
    std::string fps = format_number(mark_fps_shown, 0), ms = format_number(mark_ms_shown, 2);
    int64 secs = static_cast<int64>(now_us() / 1000000) + static_cast<int64>(utc_offset_hours * 3600.0);
    int64 day = ((secs % 86400) + 86400) % 86400;
    std::string clock = two_digits(day / 3600) + ":" + two_digits(day / 60 % 60) + ":" + two_digits(day % 60);
    std::string brand = upper(mark_name);
    float64 num = 12.0, unit = 11.5, brand_w = 0.0;
    for (uint64 i = 0; i < brand.size(); i += 1)
        brand_w += render::get_text_size(font, brand.substr(i, 1), num).x + (i + 1 < brand.size() ? 2.2 : 0.0);
    float64 w3 = render::get_text_size(font, "000", num).x, w4 = render::get_text_size(font, "0.00", num).x;
    float64 fps_text = render::get_text_size(font, fps, num).x, ms_text = render::get_text_size(font, ms, num).x;
    float64 fps_num = ov_spring(kid(SALT_MARK, 3), fps_text > w3 ? fps_text : w3, fps_text > w3 ? fps_text : w3, 0.34, 1.0);
    float64 ms_num = ov_spring(kid(SALT_MARK, 4), ms_text > w4 ? ms_text : w4, ms_text > w4 ? ms_text : w4, 0.34, 1.0);
    float64 fps_unit = render::get_text_size(font, "fps", unit).x, ms_unit = render::get_text_size(font, "ms", unit).x;
    float64 info_w = mark_text.size() != 0 ? render::get_text_size(font, mark_text, unit).x : 0.0;
    float64 clock_w = render::get_text_size(font, "00:00:00", num).x, sep = 25.0;
    float64 w = 14.0 + 16.0 + 8.0 + brand_w + 14.0, h = 32.0, margin = 16.0;
    if (mark_fps) w += sep + fps_num + 4.0 + fps_unit + sep + ms_num + 4.0 + ms_unit;
    if (info_w > 0.0) w += sep + info_w;
    w += sep + clock_w;
    w = floor(w + 0.999);
    float64 corner_x = mark_corner % 2 == 1 ? view.x - margin - w : margin, corner_y = mark_corner >= 2 ? view.y - margin - h : margin;
    uint64 kx = kid(SALT_MARK, 1), ky = kid(SALT_MARK, 2);
    float64 x, y;
    if (mark_dragging && ov_down) {
        x = ov_spring(kx, ov_mouse.x - mark_grab_x, corner_x, 0.08, 1.0);
        y = ov_spring(ky, ov_mouse.y - mark_grab_y, corner_y, 0.08, 1.0);
    } else {
        if (mark_dragging) {
            mark_dragging = false;
            float64 mx = ov_store[kx ^ SALT_ANIM] + w * 0.5, my = ov_store[ky ^ SALT_ANIM] + h * 0.5;
            mark_corner = (mx > view.x * 0.5 ? 1 : 0) + (my > view.y * 0.5 ? 2 : 0);
            corner_x = mark_corner % 2 == 1 ? view.x - margin - w : margin;
            corner_y = mark_corner >= 2 ? view.y - margin - h : margin;
        }
        x = ov_spring(kx, corner_x, corner_x, 0.42, 0.72);
        y = ov_spring(ky, corner_y, corner_y, 0.42, 0.72);
    }
    x = floor(x + 0.5);
    y = floor(y + 0.5);
    bool over = ov_mouse.x >= x && ov_mouse.x < x + w && ov_mouse.y >= y && ov_mouse.y < y + h;
    if (over && ov_pressed && !mark_dragging && toast_drag == 0) {
        mark_dragging = true;
        mark_grab_x = ov_mouse.x - x;
        mark_grab_y = ov_mouse.y - y;
    }
    float64 lift = ov_spring(kid(SALT_MARK, 5), over || mark_dragging ? 1.0 : 0.0, 0.0, 0.22, 1.0);
    ov_alpha = 1.0;
    float64 grow = 0.03 * lift * 0.5;
    Style pill = style_solid(with_alpha(theme.raised, 0.86 + 0.10 * lift), (h + h * grow * 2.0) * 0.5);
    pill.stroke = with_alpha(theme.text, 0.12 + 0.06 * lift);
    pill.stroke_w = 1.0;
    pill.shadow = color(0, 0, 0, theme.dark ? 90 : 50);
    pill.shadow_blur = 16.0 + 6.0 * lift;
    pill.shadow_y = 5.0;
    ov_paint(x - w * grow, y - h * grow, w + w * grow * 2.0, h + h * grow * 2.0, pill);
    float64 cy = y + h * 0.5, at = x + 14.0;
    float64 spin = static_cast<float64>(now_us() % 9000000) / 9000000.0 * 6.283185307;
    std::vector<float32> outer, inner;
    for (int64 k = 0; k < 4; k += 1) {
        float64 a = spin + 1.570796327 * static_cast<float64>(k), b = -spin + 1.570796327 * static_cast<float64>(k);
        outer.push_back(static_cast<float32>(at + 8.0 + cos(a) * 7.5)); outer.push_back(static_cast<float32>(cy + sin(a) * 7.5));
        inner.push_back(static_cast<float32>(at + 8.0 + cos(b) * 3.0)); inner.push_back(static_cast<float32>(cy + sin(b) * 3.0));
    }
    render::draw_polygon(outer, mix(theme.accent2, theme.accent, 0.5), 1.0, true);
    render::draw_polygon(inner, with_alpha(theme.window_bg, 0.85), 1.0, true);
    at += 24.0;
    for (uint64 i = 0; i < brand.size(); i += 1) {
        std::string letter = brand.substr(i, 1);
        if (letter != " ") ov_text_mid(letter, at, cy, with_alpha(theme.text, 0.92), num);
        at += render::get_text_size(font, letter, num).x + 2.2;
    }
    at -= 2.2;
    if (mark_fps) {
        color fps_color = mark_fps_shown >= 100.0 ? theme.success : (mark_fps_shown >= 50.0 ? theme.warning : theme.danger);
        at = mark_divider(at, cy);
        ov_text_mid(fps, at + fps_num - fps_text, cy, fps_color, num);
        at += fps_num + 4.0;
        ov_text_mid("fps", at, cy, with_alpha(theme.text, 0.46), unit);
        at += fps_unit;
        at = mark_divider(at, cy);
        ov_text_mid(ms, at + ms_num - ms_text, cy, with_alpha(theme.text, 0.90), num);
        at += ms_num + 4.0;
        ov_text_mid("ms", at, cy, with_alpha(theme.text, 0.46), unit);
        at += ms_unit;
    }
    if (info_w > 0.0) {
        at = mark_divider(at, cy);
        ov_text_mid(mark_text, at, cy, with_alpha(theme.text, 0.70), unit);
        at += info_w;
    }
    at = mark_divider(at, cy);
    ov_text_mid(clock, at, cy, with_alpha(theme.text, 0.90), num);
}
void overlay_pass() {
    uint64 t = now_us();
    float64 real = overlay_last == 0 ? 0.016 : clampf(static_cast<float64>(t - overlay_last) / 1000000.0, 0.0, 0.1);
    overlay_last = t;
    if (real > 0.0005) overlay_fps += (1.0 / real - overlay_fps) * 0.05;
    if (!mark_on && toast_uid.size() == 0) return;
    if (font == 0 || !themed) return;
    ov_dt = real;
    ov_mouse = get_mouse_pos();
    ov_down = key_down(vk::lbutton);
    ov_pressed = ov_down && !ov_was_down;
    ov_was_down = ov_down;
    draw_watermark();
    draw_toasts();
}
void draw_tooltip() {
    if (tip_seen == 0) { tip_id = 0; return; }
    tip_seen = 0;
    tip_wait += dt;
    if (tip_wait < 0.45) return;
    global_alpha = clampf((tip_wait - 0.45) * 8.0, 0.0, 1.0);
    float64 small = theme.font_px - 2.0;
    vec2 size = render::get_text_size(font, tip_text, small);
    float64 w = size.x + 20.0, h = size.y + 12.0;
    paint_rect(tip_x - w * 0.5, tip_y, w, h, popup_style(8.0));
    text_px(tip_text, tip_x - size.x * 0.5, tip_y + 6.0, theme.text, small);
    global_alpha = 1.0;
}
void draw_popup() {
    if (!popup_open) return;
    float64 a = clampf(spring(popup_id ^ SALT_POP, 1.0, 0.28, 0.86), 0.0, 1.0);
    vec2 view = render::get_view_size();
    bool drop = popup_kind != 1, orb = false;
    float64 w = popup_w > 0.0 ? popup_w : 236.0, h = 0.0;
    if (popup_kind == 2) h = picker_side(w - 12.0, pick_alpha, orb) + 12.0;
    else h = menu_height(-1);
    if (popup_x + w > view.x - 8.0) popup_x = view.x - 8.0 - w;
    if (popup_y + h > view.y - 8.0) popup_y = view.y - 8.0 - h;
    popup_h = h;
    popup_draw_w = w;
    float64 rolled = drop ? (h * a > 1.0 ? h * a : 1.0) : h;
    global_alpha = drop ? smooth01(0.0, 0.3, a) : a;
    paint_rect(popup_x, popup_y, w, rolled, popup_style(rolled * 0.5 < 18.0 ? rolled * 0.5 : 18.0));
    global_alpha = drop ? smooth01(0.15, 0.75, a) : a;
    bool clipped = drop && a < 0.999;
    if (clipped) render::clip_push(vec2(popup_x - 8.0, popup_y), vec2(w + 16.0, rolled));
    if (popup_kind == 2) {
        picker_body(popup_id ^ SALT_POP, popup_x + 6.0, popup_y + 6.0, w - 12.0, pick_color, pick_alpha, true);
        if (clipped) render::clip_pop();
        if (mouse_pressed && !popup_opened_now && !in_rect(popup_x, popup_y, w, h)) popup_open = false;
        global_alpha = 1.0;
        return;
    }
    int64 hot = menu_rows(-1, popup_x, popup_y, w);
    if (clipped) render::clip_pop();
    bool inside = in_rect(popup_x, popup_y, w, h);
    if (hot >= 0) {
        if ((popup_flag(static_cast<uint64>(hot)) & MENU_SUB) != 0) {
            if (popup_sub != hot) spring_reset(kid(popup_id, 91), 0.0);
            popup_sub = hot;
            sub_y = menu_hot_y - 6.0;
        } else popup_sub = -1;
    }
    int64 sub_hot = -1;
    bool in_sub = false;
    sub_shown = popup_sub >= 0;
    if (sub_shown) {
        sub_w = menu_width(popup_sub);
        sub_h = menu_height(popup_sub);
        sub_x = popup_x + w + 4.0;
        if (sub_x + sub_w > view.x - 8.0 && popup_x - 4.0 - sub_w >= 8.0) sub_x = popup_x - 4.0 - sub_w;
        if (sub_y + sub_h > view.y - 8.0) sub_y = view.y - 8.0 - sub_h;
        global_alpha = a * clampf(spring(kid(popup_id, 91), 1.0, 0.28, 0.86), 0.0, 1.0);
        sub_hot = menu_panel(popup_sub, sub_x, sub_y, sub_w);
        in_sub = in_rect(sub_x, sub_y, sub_w, sub_h) || in_rect(sub_x < popup_x ? sub_x + sub_w : popup_x + w, menu_hot_y, 4.0, 34.0);
    }
    if (mouse_pressed && !popup_opened_now) {
        int64 pick = in_sub ? sub_hot : hot;
        if (pick >= 0 && (popup_flag(static_cast<uint64>(pick)) & MENU_SUB) == 0) {
            popup_result_id = popup_id;
            popup_result = pick;
            popup_has_result = true;
            if (popup_kind == 0) popup_selected = pick;
            else popup_open = false;
        } else if (!inside && !in_sub) popup_open = false;
    }
    global_alpha = 1.0;
}
void end_frame() {
    input_blocked = false;
    disabled = false;
    in_window = false;
    global_alpha = 1.0;
    draw_tooltip();
    draw_popup();
    frame_ms = static_cast<float64>(now_us() - now) / 1000.0;
    if (overlay_routine_id == -1) overlay_pass();
    global_alpha = 1.0;
}
void overlay_draw(int64 data) { overlay_pass(); }
void overlay_start() {
    if (overlay_routine_id != -1) return;
    overlay_routine_id = register_routine(reinterpret_cast<int64>(overlay_draw), 0);
}
void overlay_stop() {
    if (overlay_routine_id != -1) unregister_routine(overlay_routine_id);
    overlay_routine_id = -1;
    ov_release();
}
const uint64 SALT_MODE = 0x76882197aea33454ULL, SALT_RW = 0x1dcac40ca9b6568bULL, SALT_RH = 0xa49747eec0093b12ULL, SALT_AX = 0x99bdd91d2e2df119ULL, SALT_AY = 0xaec7be6243dbd9a9ULL,
             SALT_AW = 0xe579fb955ddf7388ULL, SALT_AH = 0x03c513e0abe9b84cULL, SALT_SIDE = 0x75f37fc4e452c48cULL, SALT_BTN = 0x53d63f799d3f9508ULL;
float64 hub_side_w = 210.0, hub_foot_h = 0.0, hub_min_w = 680.0, hub_min_h = 440.0;
float64 hub_alpha = 1.0, hub_body_y = 0, hub_body_h = 0;
float64 page_x = 0, page_w = 0, hub_dir = 1.0;
uint64 page_id = 0, hub_selected = 0;
int64 hub_mode = 0;
bool hub_drawn = false, hub_hosted = false, page_open = false, page_ghost = false, page_saved_block = false;
std::string hub_profile = "", hub_version = "", hub_crumb = "";
std::vector<std::string> hub_labels;
std::vector<uint64> hub_ids;
std::vector<int64> hub_icons;
void glyph(const std::string& label_text, float64 cx, float64 cy, color c) {
    float64 box = 20.0;
    outline(cx - box * 0.5, cy - box * 0.5, box, box, c, 5.0);
    if (label_text.size() == 0) return;
    std::string letter = label_text.substr(0, 1);
    vec2 size = text_size(letter);
    text(letter, cx - size.x * 0.5, cy - size.y * 0.5, c);
}
std::string upper(const std::string& s) {
    std::string out = "";
    for (uint64 i = 0; i < s.size(); i += 1) {
        int64 code = static_cast<int64>(s[i]);
        if (code >= 97 && code <= 122) out += std::string(1, static_cast<char>(code - 32));
        else out += s.substr(i, 1);
    }
    return out;
}
float64 spaced_text(const std::string& s, float64 x, float64 y, color c, float64 px, float64 spacing) {
    float64 at = x;
    for (uint64 i = 0; i < s.size(); i += 1) {
        std::string letter = s.substr(i, 1);
        text_px(letter, at, y, c, px);
        at += floor(render::get_text_size(font, letter, px).x + spacing + 0.5);
    }
    return at - x;
}
void arc_points(std::vector<float32>& pts, float64 cx, float64 cy, float64 r, float64 a0, float64 a1) {
    int64 steps = 8;
    for (int64 i = 0; i <= steps; i += 1) {
        float64 a = (a0 + (a1 - a0) * static_cast<float64>(i) / static_cast<float64>(steps)) * 0.01745329252;
        pts.push_back(static_cast<float32>(cx + cos(a) * r));
        pts.push_back(static_cast<float32>(cy + sin(a) * r));
    }
}
void poly_point(std::vector<float32>& pts, float64 x, float64 y) {
    pts.push_back(static_cast<float32>(x));
    pts.push_back(static_cast<float32>(y));
}
float64 tile_top(float64 x, float64 xlt, float64 xlb, float64 y0, float64 y1, float64 r) {
    if (xlb < xlt && x < xlt) return y0 + (y1 - y0) * (xlt - x) / (xlt - xlb);
    if (r > 0.0 && x < xlt + r) {
        float64 d = xlt + r - x, q = r * r - d * d;
        return y0 + r - (q > 0.0 ? sqrt(q) : 0.0);
    }
    return y0;
}
float64 tile_bottom(float64 x, float64 xrt, float64 xrb, float64 y0, float64 y1, float64 r) {
    if (xrb < xrt && x > xrb) return y1 - (y1 - y0) * (x - xrb) / (xrt - xrb);
    if (r > 0.0 && x > xrt - r) {
        float64 d = x - (xrt - r), q = r * r - d * d;
        return y1 - r + (q > 0.0 ? sqrt(q) : 0.0);
    }
    return y1;
}
void strip_tile(float64 xlt, float64 xlb, float64 xrt, float64 xrb, float64 y0, float64 y1, float64 r_tl, float64 r_br, color c0, color c1) {
    float64 xa = xlt < xlb ? xlt : xlb, xz = xrt > xrb ? xrt : xrb;
    if (xz <= xa) return;
    int64 n = static_cast<int64>(xz - xa + 0.999);
    if (n < 1) n = 1;
    float64 step = (xz - xa) / static_cast<float64>(n);
    for (int64 k = 0; k < n; k += 1) {
        float64 a = xa + step * static_cast<float64>(k), b = a + step + (k + 1 < n ? 0.5 : 0.0);
        std::vector<float32> pts;
        poly_point(pts, a, tile_top(a, xlt, xlb, y0, y1, r_tl));
        poly_point(pts, b, tile_top(b, xlt, xlb, y0, y1, r_tl));
        poly_point(pts, b, tile_bottom(b, xrt, xrb, y0, y1, r_br));
        poly_point(pts, a, tile_bottom(a, xrt, xrb, y0, y1, r_br));
        render::draw_polygon(pts, faded(mix(c0, c1, (static_cast<float64>(k) + 0.5) / static_cast<float64>(n))), 1.0, true);
    }
}
void hub_mark(float64 cx, float64 cy) {
    float64 local = static_cast<float64>(now % 8000000) / 1000000.0;
    for (int64 k = 0; k < 2; k += 1) {
        float64 t = clampf((local - (k == 1 ? 0.12 : 0.0)) / 1.2, 0.0, 1.0);
        float64 eased = t < 0.5 ? 4.0 * t * t * t : 1.0 - (2.0 - 2.0 * t) * (2.0 - 2.0 * t) * (2.0 - 2.0 * t) * 0.5;
        float64 sx = cos(eased * 6.2831853072);
        float64 radius = k == 0 ? 8.0 : 3.2;
        float64 half = (fabs(sx) > 0.06 ? fabs(sx) : 0.06) * radius;
        color c = k == 0 ? with_alpha(theme.accent_text, 0.9) : mix(theme.accent2, theme.accent, 0.5);
        if (sx < 0.0) c = mix(c, color(0, 0, 0, c.a), 0.25);
        std::vector<float32> pts;
        poly_point(pts, cx, cy - radius);
        poly_point(pts, cx + half, cy);
        poly_point(pts, cx, cy + radius);
        poly_point(pts, cx - half, cy);
        render::draw_polygon(pts, faded(c), 1.0, true);
    }
}
void avatar(const std::string& name, float64 cx, float64 cy, float64 radius) {
    circle(vec2(cx, cy), radius, theme.text, 1.0, true);
    std::string initials = "";
    for (uint64 i = 0; i < name.size() && initials.size() < 2; i += 1) {
        bool starts = i == 0 || name[i - 1] == ' ';
        if (starts && name[i] != ' ') initials += upper(name.substr(i, 1));
    }
    float64 px = radius * 0.95;
    vec2 size = render::get_text_size(font, initials, px);
    text_px(initials, cx - size.x * 0.5, cy - size.y * 0.5, theme.window_bg, px);
    circle(vec2(cx + radius * 0.72, cy + radius * 0.72), radius * 0.34, theme.window_bg, 1.0, true);
    circle(vec2(cx + radius * 0.72, cy + radius * 0.72), radius * 0.22, theme.success, 1.0, true);
}
void hub_footer(const std::string& profile, const std::string& version) {
    hub_profile = profile;
    hub_version = version;
    hub_foot_h = profile.size() != 0 || version.size() != 0 ? 40.0 : 0.0;
}
vec2 outline_point(float64 x, float64 y, float64 w, float64 h, float64 r, float64 s) {
    float64 limit = w < h ? w * 0.5 : h * 0.5;
    if (r > limit) r = limit;
    float64 sw = w - 2.0 * r, sh = h - 2.0 * r, arc = 1.5707963268 * r;
    float64 total = 2.0 * (sw + sh) + 4.0 * arc;
    if (total < 1.0) return vec2(x, y);
    s -= floor(s / total) * total;
    if (s < sw) return vec2(x + r + s, y);
    s -= sw;
    if (s < arc) { float64 t = s / r; return vec2(x + w - r + sin(t) * r, y + r - cos(t) * r); }
    s -= arc;
    if (s < sh) return vec2(x + w, y + r + s);
    s -= sh;
    if (s < arc) { float64 t = s / r; return vec2(x + w - r + cos(t) * r, y + h - r + sin(t) * r); }
    s -= arc;
    if (s < sw) return vec2(x + w - r - s, y + h);
    s -= sw;
    if (s < arc) { float64 t = s / r; return vec2(x + r - sin(t) * r, y + h - r + cos(t) * r); }
    s -= arc;
    if (s < sh) return vec2(x, y + h - r - s);
    s -= sh;
    float64 t = r > 0.0 ? s / r : 0.0;
    return vec2(x + r - cos(t) * r, y + r - sin(t) * r);
}
void comet(float64 x, float64 y, float64 w, float64 h, float64 r, float64 strength) {
    float64 limit = w < h ? w * 0.5 : h * 0.5;
    if (r > limit) r = limit;
    float64 total = 2.0 * (w - 2.0 * r + h - 2.0 * r) + 6.2831853072 * r;
    if (w < 2.0 || h < 2.0 || total < 8.0) return;
    float64 head = static_cast<float64>(now % 5000000) / 5000000.0 * total;
    int64 pieces = 14;
    float64 step = 3.0;
    for (int64 j = 0; j < pieces; j += 1) {
        float64 fall = 1.0 - static_cast<float64>(j) / static_cast<float64>(pieces);
        vec2 a = outline_point(x, y, w, h, r, head - step * static_cast<float64>(j));
        vec2 b = outline_point(x, y, w, h, r, head - step * static_cast<float64>(j + 1));
        line(a, b, with_alpha(theme.accent, 0.60 * fall * fall * strength), 1.0);
    }
}
bool title_button(uint64 id, float64 cx, float64 cy, const std::string& icon_name) {
    bool hot, held;
    bool clicked = click_behavior(id, cx - 15.0, cy - 15.0, 30.0, 30.0, hot, held);
    float64 hover = spring_snappy(id, hot ? 1.0 : 0.0);
    if (hover > 0.004) circle(vec2(cx, cy), 15.0, with_alpha(theme.text, 0.09 * hover), 1.0, true);
    icon(icon_name, cx, cy, 16.0, mix(theme.text_muted, theme.text, hover));
    return clicked;
}
bool hub_palette_hit = false;
bool hub_palette_clicked() { return hub_palette_hit; }
bool begin_hub(const std::string& title, float64 x, float64 y, float64 w, float64 h) {
    hub_palette_hit = false;
    hub_drawn = false;
    page_open = false;
    win_drawn = false;
    hub_hosted = use_host;
    hub_labels.clear();
    hub_ids.clear();
    hub_icons.clear();
    if (font == 0) return false;
    win_id = hash(title, 0);
    vec2 view = render::get_view_size();
    if (hub_hosted && store.count(win_id ^ SALT_X) == 0) {
        vec2 pos = host_frame.get_pos(), size = host_frame.get_size();
        x = pos.x; y = pos.y; w = size.x; h = size.y;
    }
    float64 rx = sget(win_id ^ SALT_X, x), ry = sget(win_id ^ SALT_Y, y);
    float64 rw = sget(win_id ^ SALT_RW, w), rh = sget(win_id ^ SALT_RH, h);
    hub_mode = static_cast<int64>(sget(win_id ^ SALT_MODE, 0.0));
    float64 th = theme.title_height;
    float64 tx = rx, ty = ry, tw = rw, tht = rh;
    if (hub_mode == 1) { tx = 0.0; ty = 0.0; tw = view.x; tht = view.y; }
    if (hub_mode == 2) { tw = rw < 300.0 ? rw : 300.0; tht = th; }
    win_x = spring(win_id ^ SALT_AX, tx, 0.45, 1.0);
    win_y = spring(win_id ^ SALT_AY, ty, 0.45, 1.0);
    win_w = spring(win_id ^ SALT_AW, tw, 0.45, 1.0);
    win_h = spring(win_id ^ SALT_AH, tht, 0.45, 1.0);
    float64 buttons_w = 168.0 + (hub_profile.size() != 0 ? 44.0 : 0.0);
    if (hub_mode != 1) {
        if (!input_blocked && in_rect(win_x, win_y, win_w - buttons_w, th) && mouse_pressed && active_id == 0) {
            active_id = win_id;
            drag_off_x = mouse.x - win_x;
            drag_off_y = mouse.y - win_y;
        }
        if (active_id == win_id && mouse_down) {
            rx = clampf(mouse.x - drag_off_x, 0.0, view.x - win_w > 0.0 ? view.x - win_w : 0.0);
            ry = clampf(mouse.y - drag_off_y, 0.0, view.y - th > 0.0 ? view.y - th : 0.0);
            sset(win_id ^ SALT_X, rx);
            sset(win_id ^ SALT_Y, ry);
            spring_reset(win_id ^ SALT_AX, rx);
            spring_reset(win_id ^ SALT_AY, ry);
            win_x = rx;
            win_y = ry;
        }
    }
    uint64 grip = win_id ^ SALT_RW;
    if (hub_mode == 0) {
        if (!input_blocked && in_rect(win_x + win_w - 18.0, win_y + win_h - 18.0, 18.0, 18.0) && mouse_pressed && active_id == 0) {
            active_id = grip;
            drag_off_x = win_x + win_w - mouse.x;
            drag_off_y = win_y + win_h - mouse.y;
        }
        if (active_id == grip && mouse_down) {
            rw = mouse.x + drag_off_x - win_x;
            rh = mouse.y + drag_off_y - win_y;
            if (rw < hub_min_w) rw = hub_min_w;
            if (rh < hub_min_h) rh = hub_min_h;
            sset(win_id ^ SALT_RW, rw);
            sset(win_id ^ SALT_RH, rh);
            spring_reset(win_id ^ SALT_AW, rw);
            spring_reset(win_id ^ SALT_AH, rh);
            win_w = rw;
            win_h = rh;
        }
    }
    if (hub_hosted) {
        host_frame.set_pos(vec2(win_x, win_y));
        host_frame.set_size(vec2(win_w, win_h));
        host_widget.set_size(vec2(win_w, win_h));
    }
    hub_alpha = appear(hash(title, SALT_SHOWN));
    global_alpha = hub_alpha;
    float64 radius = theme.window_rounding;
    if (radius > win_h * 0.5) radius = win_h * 0.5;
    frame_surface(win_x, win_y, win_w, win_h, th, radius);
    float64 tile = 46.0, slant = 14.0, inner = radius - 1.0;
    strip_tile(win_x + 1.0, win_x + 1.0, win_x + tile + slant, win_x + tile, win_y + 1.0, win_y + th, inner, 0.0, theme.accent, mix(theme.accent, theme.accent2, 0.8));
    hub_mark(win_x + (tile + slant * 0.5) * 0.5 + 1.0, win_y + th * 0.5);
    text_px(visible(title), win_x + tile + slant + 16.0, win_y + (th - render::get_text_size(font, title, theme.font_px + 1.0).y) * 0.5,
            theme.text, theme.font_px + 1.0);
    if (hub_mode != 2) fill(win_x + 1.0, win_y + th, win_w - 2.0, 1.0, with_alpha(theme.text, 0.07), 0.0);
    in_window = true;
    clip_top = win_y;
    clip_bottom = win_y + win_h;
    float64 by = win_y + th * 0.5, bx = win_x + win_w - 30.0;
    if (title_button(win_id ^ SALT_BTN, bx, by, "x")) {
        if (hub_hosted) host_layer.set_visible(false);
        else hub_mode = 2;
    }
    if (title_button(win_id ^ SALT_BTN ^ GOLDEN, bx - 36.0, by, hub_mode == 1 ? "minimize-2" : "maximize-2")) hub_mode = hub_mode == 1 ? 0 : 1;
    if (title_button(win_id ^ SALT_BTN ^ (GOLDEN * 2), bx - 72.0, by, hub_mode == 2 ? "square" : "minus")) hub_mode = hub_mode == 2 ? 0 : 2;
    fill(bx - 96.0, by - 9.0, 1.0, 18.0, with_alpha(theme.text, 0.12), 0.0);
    hub_palette_hit = title_button(win_id ^ SALT_BTN ^ (GOLDEN * 3), bx - 120.0, by, "palette");
    if (hub_profile.size() != 0) avatar(hub_profile, bx - 158.0, by, 11.0);
    sset(win_id ^ SALT_MODE, static_cast<float64>(hub_mode));
    if (hub_mode == 2 || win_h < th + hub_foot_h + 60.0) {
        global_alpha = 1.0;
        in_window = false;
        return false;
    }
    hub_body_y = win_y + th + 1.0;
    hub_body_h = win_h - th - 1.0 - hub_foot_h;
    clip_top = hub_body_y;
    clip_bottom = win_y + win_h - 1.0;
    hub_drawn = true;
    return true;
}
bool begin_host_hub(const std::string& title) {
    if (!host_visible()) {
        spring_reset(hash(title, SALT_SHOWN), 0.0);
        hub_drawn = false;
        win_drawn = false;
        active_id = 0; focus_id = 0; listen_id = 0; popup_open = false;
        return false;
    }
    use_host = true;
    bool open = begin_hub(title, 0, 0, 0, 0);
    use_host = false;
    return open;
}
void close_page() {
    if (!page_open) return;
    end_columns();
    row_pending = false;
    render::clip_pop();
    paint_cut = false;
    float64 view_h = hub_body_h, content_h = cur_y - content_top + theme.padding;
    float64 max_scroll = content_h > view_h ? content_h - view_h : 0.0;
    float64 scroll = sget(page_id ^ SALT_SCROLL, 0.0);
    if (!input_blocked && scroll_delta != 0.0 && in_rect(page_x, hub_body_y, page_w, view_h)) scroll -= scroll_delta * 40.0;
    scroll = clampf(scroll, 0.0, max_scroll);
    sset(page_id ^ SALT_SCROLL, scroll);
    if (max_scroll > 0.0) {
        float64 bar_h = view_h * view_h / content_h;
        if (bar_h < 24.0) bar_h = 24.0;
        fill(page_x + page_w - 7.0, hub_body_y + (view_h - bar_h) * (scroll / max_scroll) + 2.0, 3.0, bar_h - 4.0, with_alpha(theme.text, 0.18), 1.5);
    }
    if (page_ghost) { input_blocked = page_saved_block; page_ghost = false; }
    clip_top = hub_body_y;
    clip_bottom = win_y + win_h - 1.0;
    global_alpha = hub_alpha;
    id_scope = 0;
    page_open = false;
}
void open_page(uint64 id, const std::string& title, const std::string& note, float64 shown, float64 offset, bool ghost) {
    global_alpha = hub_alpha * shown;
    page_id = id;
    id_scope = id;
    page_x = win_x + hub_side_w;
    page_w = win_w - hub_side_w;
    clip_top = hub_body_y;
    clip_bottom = hub_body_y + hub_body_h - 1.0;
    render::clip_push(vec2(page_x, clip_top), vec2(page_w, clip_bottom - clip_top));
    paint_cut = true; paint_cut_top = clip_top; paint_cut_bottom = clip_bottom;
    cur_x = page_x + 20.0;
    cur_w = page_w - 40.0 - 6.0;
    content_top = floor(clip_top + 22.0 - sget(page_id ^ SALT_SCROLL, 0.0) + offset + 0.5);
    cur_x = floor(cur_x + 0.5);
    cur_y = content_top;
    col_active = false;
    row_pending = false;
    row_index = 0;
    page_open = true;
    page_ghost = ghost;
    if (ghost) { page_saved_block = input_blocked; input_blocked = true; }
    else hub_crumb = "";
    float64 big = theme.font_px + 7.5;
    text_px(title, cur_x + 12.0, cur_y, theme.text, big);
    cur_y += render::get_text_size(font, title, big).y + 6.0;
    if (note.size() != 0) {
        float64 small = theme.font_px - 2.0;
        text_px(note, cur_x + 12.0, cur_y, theme.text_muted, small);
        cur_y += render::get_text_size(font, note, small).y;
    }
    cur_y += 12.0;
}
void hub_section(const std::string& label_text) {
    if (!hub_drawn) return;
    close_page();
    hub_labels.push_back(label_text);
    hub_ids.push_back(0);
    hub_icons.push_back(-1);
}
bool hub_tab(const std::string& label_text, const std::string& icon_name, const std::string& note) {
    if (!hub_drawn) return false;
    close_page();
    uint64 id = hash(label_text, win_id ^ 0x48554254);
    hub_labels.push_back(visible(label_text));
    hub_ids.push_back(id);
    hub_icons.push_back(icon_index(icon_name));
    if (hub_selected == 0) hub_selected = id;
    bool selected = id == hub_selected;
    float64 shown = clampf(spring(id ^ SALT_SHOWN, selected ? 1.0 : 0.0, selected ? 0.34 : 0.20, 1.0), 0.0, 1.0);
    if (!selected && shown <= 0.003) return false;
    float64 offset = floor((selected ? 1.0 : -1.0) * hub_dir * 12.0 * (1.0 - shown) + 0.5);
    open_page(id, visible(label_text), note, shown, offset, !selected);
    return true;
}
bool pill_tabs(const std::string& name, const std::vector<std::string>& labels, const std::vector<std::string>& icons, int64& index) {
    if (labels.size() == 0) return false;
    uint64 base = widget_id(name);
    float64 h = 42.0, x = floor(cur_x + 12.0), y = floor(cur_y);
    cur_y += h + 12.0;
    row_pending = false;
    row_index = 0;
    std::vector<float64> widths, starts;
    float64 at = 6.0;
    for (uint64 i = 0; i < labels.size(); i += 1) {
        bool has_icon = i < icons.size() && icons[i].size() != 0;
        float64 w = floor(text_size(labels[i]).x + (has_icon ? 26.0 : 0.0) + 32.0 + 0.999);
        widths.push_back(w);
        starts.push_back(at);
        at += w + 6.0;
    }
    fill(x, y, at, h, ink_a(0.035), h * 0.5);
    outline(x, y, at, h, ink_a(0.07), h * 0.5);
    bool changed = false;
    std::vector<float64> hovers, presses;
    for (uint64 i = 0; i < labels.size(); i += 1) {
        uint64 tid = base ^ ((i + 1) * GOLDEN);
        bool hot, held;
        if (click_behavior(tid, x + starts[i], y + 6.0, widths[i], h - 12.0, hot, held) && index != static_cast<int64>(i)) {
            index = static_cast<int64>(i);
            changed = true;
        }
        hovers.push_back(spring_snappy(tid, hot ? 1.0 : 0.0));
        presses.push_back(spring_snappy(kid(tid, 2), held ? 1.0 : 0.0));
    }
    if (index < 0) index = 0;
    if (index >= static_cast<int64>(labels.size())) index = static_cast<int64>(labels.size()) - 1;
    uint64 kx = base ^ SALT_IND, kw = base ^ SALT_IND ^ GOLDEN;
    float64 sel_x = spring_bouncy(kx, starts[static_cast<uint64>(index)]), sel_w = spring_bouncy(kw, widths[static_cast<uint64>(index)]);
    float64 stretch = fabs(sget(kx ^ SALT_VEL, 0.0)) * 0.012;
    if (stretch > 10.0) stretch = 10.0;
    Style pill = style_solid(with_alpha(mix(theme.raised, theme.text, theme.dark ? 0.24 : 0.08), 0.92), (h - 12.0) * 0.5);
    pill.stroke = theme.dark ? color(255, 255, 255, 76) : color(0, 0, 0, 26);
    pill.stroke_w = 1.0;
    pill.shadow = color(0, 0, 0, theme.dark ? 66 : 26);
    pill.shadow_blur = 10.0;
    pill.shadow_y = 3.0;
    paint_rect(x + sel_x - stretch * 0.5, y + 6.0, sel_w + stretch, h - 12.0, pill);
    for (uint64 i = 0; i < labels.size(); i += 1) {
        uint64 tid = base ^ ((i + 1) * GOLDEN);
        bool has_icon = i < icons.size() && icons[i].size() != 0;
        float64 k = clampf(spring_smooth(tid ^ SALT_SHOWN, index == static_cast<int64>(i) ? 1.0 : 0.0), 0.0, 1.0);
        float64 shade = (0.04 * hovers[i] + 0.03 * presses[i]) * (1.0 - k);
        if (shade > 0.002) fill(x + starts[i], y + 6.0, widths[i], h - 12.0, ink_a(shade), (h - 12.0) * 0.5);
        color c = mix(ink_a(0.60 + 0.2 * hovers[i]), ink_a(0.96), k);
        float64 content = (has_icon ? 26.0 : 0.0) + text_size(labels[i]).x;
        float64 ix = floor(x + starts[i] + (widths[i] - content) * 0.5 + 0.5);
        if (has_icon) {
            icon(icons[i], ix + 9.0, y + h * 0.5, 18.0, mix(c, theme.accent, k));
            ix += 26.0;
        }
        text_in_row(labels[i], ix, y, h, c);
    }
    if (!page_ghost) hub_crumb = labels[static_cast<uint64>(index)];
    return changed;
}
void end_hub() {
    if (!hub_drawn) { global_alpha = 1.0; in_window = false; return; }
    close_page();
    float64 x = win_x, y = hub_body_y, w = hub_side_w, h = hub_body_h;
    fill(x + 1.0, y, w - 1.0, h, with_alpha(theme.sidebar, 0.55), 0.0);
    fill(x + w - 1.0, y, 1.0, h, with_alpha(theme.text, 0.07), 0.0);
    float64 side_scroll = sget(win_id ^ SALT_SIDE, 0.0);
    float64 iy = y + 8.0 - side_scroll, ix = x + 8.0, iw = w - 17.0, item = 36.0;
    float64 list_top = iy;
    clip_top = y;
    clip_bottom = y + h;
    render::clip_push(vec2(x, y), vec2(w - 1.0, h));
    int64 selected_index = -1, clicked_index = -1;
    for (uint64 i = 0; i < hub_ids.size(); i += 1)
        if (hub_ids[i] == hub_selected) selected_index = static_cast<int64>(i);
    bool first = true;
    for (uint64 i = 0; i < hub_ids.size(); i += 1) {
        uint64 id = hub_ids[i];
        if (id == 0) {
            float64 sh = first ? 30.0 : 44.0, px = theme.font_px - 3.5;
            float64 th = render::get_text_size(font, "A", px).y;
            spaced_text(upper(hub_labels[i]), ix + 12.0, iy + sh - 11.0 - th * 0.5, with_alpha(theme.text, 0.42), px, 1.1);
            iy += sh;
            first = false;
            continue;
        }
        first = false;
        bool hot, held;
        if (click_behavior(id, ix, iy, iw, item, hot, held) && hub_selected != id) clicked_index = static_cast<int64>(i);
        bool selected = hub_selected == id;
        float64 hover = spring_snappy(id, hot ? 1.0 : 0.0);
        float64 on = clampf(spring_smooth(id ^ SALT_IND, selected ? 1.0 : 0.0), 0.0, 1.0);
        float64 shade = 0.045 * hover + 0.10 * on + (held ? 0.03 : 0.0);
        if (shade > 0.002) fill(ix, iy, iw, item, with_alpha(theme.text, shade), theme.rounding);
        if (on > 0.004) {
            float64 open_w = (iw + 4.0) * (1.0 - (1.0 - on) * (1.0 - on) * (1.0 - on));
            float64 top = iy - 2.0 > y ? iy - 2.0 : y;
            float64 bottom = iy + item + 2.0 < y + h ? iy + item + 2.0 : y + h;
            if (bottom > top) {
                render::clip_push(vec2(ix - 2.0, top), vec2(open_w, bottom - top));
                outline(ix, iy, iw, item, with_alpha(theme.text, 0.42 * on), theme.rounding);
                comet(ix + 0.5, iy + 0.5, iw - 1.0, item - 1.0, theme.rounding, on);
                render::clip_pop();
            }
        }
        float64 lit = on > hover ? on : hover;
        color icon_color = with_alpha(theme.text, 0.58 + 0.2 * hover + 0.42 * on);
        if (hub_icons[i] >= 0) icon_at(hub_icons[i], ix + 21.0, iy + item * 0.5, 18.0, icon_color);
        else glyph(hub_labels[i], ix + 21.0, iy + item * 0.5, icon_color);
        text_in_row(hub_labels[i], ix + 42.0, iy, item, with_alpha(theme.text, 0.70 + 0.25 * lit));
        iy += item + 6.0;
    }
    render::clip_pop();
    if (clicked_index >= 0) {
        hub_dir = clicked_index > selected_index ? 1.0 : -1.0;
        hub_selected = hub_ids[static_cast<uint64>(clicked_index)];
        selected_index = clicked_index;
    }
    float64 list_h = iy - list_top + 16.0, max_side = list_h > h ? list_h - h : 0.0;
    if (!input_blocked && scroll_delta != 0.0 && in_rect(x, y, w, h)) side_scroll -= scroll_delta * 40.0;
    sset(win_id ^ SALT_SIDE, clampf(side_scroll, 0.0, max_side));
    clip_top = win_y;
    clip_bottom = win_y + win_h;
    if (hub_foot_h > 0.0) {
        float64 fy = win_y + win_h - hub_foot_h, cy = fy + hub_foot_h * 0.5;
        float64 right = win_x + win_w - 1.0, bottom = win_y + win_h - 1.0;
        fill(win_x + 1.0, fy, win_w - 2.0, 1.0, with_alpha(theme.text, 0.07), 0.0);
        float64 fx = win_x + 18.0;
        if (selected_index >= 0) {
            uint64 si = static_cast<uint64>(selected_index);
            float64 come = clampf(spring_smooth(hub_ids[si] ^ SALT_BTN, 1.0), 0.0, 1.0);
            if (hub_icons[si] >= 0) icon_at(hub_icons[si], fx + 8.0, cy, 15.0, with_alpha(theme.text, 0.85 * come));
            fx += 24.0;
            float64 small = theme.font_px - 2.5;
            float64 th = render::get_text_size(font, "Ag", small).y;
            text_px(hub_labels[si], fx, cy - th * 0.5, with_alpha(theme.text, 0.78), small);
            fx += render::get_text_size(font, hub_labels[si], small).x + 8.0;
            float64 crumb = clampf(spring_smooth(win_id ^ SALT_BTN ^ SALT_IND, hub_crumb.size() != 0 ? 1.0 : 0.0), 0.0, 1.0);
            if (crumb > 0.004 && hub_crumb.size() != 0) {
                icon("chevron-right", fx + 6.0, cy, 13.0, with_alpha(theme.text, 0.30 * crumb));
                text_px(hub_crumb, fx + 18.0, cy - th * 0.5, with_alpha(theme.text, 0.52 * crumb), small);
            }
        }
        float64 name_px = theme.font_px - 2.0, version_px = theme.font_px - 3.0;
        float64 name_w = hub_profile.size() != 0 ? render::get_text_size(font, hub_profile, name_px).x : 0.0;
        float64 version_w = hub_version.size() != 0 ? render::get_text_size(font, hub_version, version_px).x : 0.0;
        float64 slant = 14.0 * hub_foot_h / theme.title_height;
        float64 version_x = right - 18.0 - version_w;
        float64 name_x = version_x - (name_w > 0.0 && version_w > 0.0 ? 8.0 : 0.0) - name_w;
        float64 mark_x = name_x - 10.0 - 8.0;
        float64 tile_w = right - (mark_x - 8.0 - 14.0) - slant * 0.5;
        float64 corner = theme.window_rounding - 1.0;
        if (corner > hub_foot_h) corner = hub_foot_h;
        strip_tile(right - tile_w, right - tile_w - slant, right, right, fy, bottom, 0.0, corner, theme.accent, mix(theme.accent, theme.accent2, 0.8));
        hub_mark(mark_x, cy);
        if (name_w > 0.0) text_px(hub_profile, name_x, cy - render::get_text_size(font, hub_profile, name_px).y * 0.5, with_alpha(theme.accent_text, 0.95), name_px);
        if (version_w > 0.0) text_px(hub_version, version_x, cy - render::get_text_size(font, hub_version, version_px).y * 0.5, with_alpha(theme.accent_text, 0.68), version_px);
    } else if (hub_mode == 0) {
        float64 gx = win_x + win_w - 8.0, gy = win_y + win_h - 8.0;
        bool near_grip = active_id == (win_id ^ SALT_RW) || in_rect(gx - 10.0, gy - 10.0, 18.0, 18.0);
        color c = near_grip ? theme.accent : theme.border;
        line(vec2(gx - 9.0, gy), vec2(gx, gy - 9.0), c, 1.5);
        line(vec2(gx - 4.0, gy), vec2(gx, gy - 4.0), c, 1.5);
    }
    global_alpha = 1.0;
    in_window = false;
    win_drawn = false;
    hub_drawn = false;
}
}
namespace gtfo {
const std::string VERSION="0.14.4";
const std::string TARGET="GTFO.exe";
const std::string NAME="GTFO ESP";
const std::string SETTINGS_FILE="gtfo-esp.cfg";
atomic_int64 loaded=atomic_int64(0);
const int64 BOX_NORMAL=0,BOX_CORNERS=1,BOX_3D=2,BOX_STYLES=3;
const int64 ITEM_PACK=0,ITEM_CONSUMABLE=1,ITEM_KEY=2,ITEM_OBJECTIVE=3,ITEM_ARTIFACT=4,ITEM_CONTAINER=5,ITEM_TERMINAL=6,ITEM_DOOR=7,ITEM_SCAN=8,ITEM_BULKHEAD=9,ITEM_SPITTER=10;
const int64 STATE_UNKNOWN=0,STATE_ASLEEP=1,STATE_DETECTING=2,STATE_AWAKE=3,STATE_SCOUT=4,STATE_PATROL=5;
struct Group {
 bool box=true;int64 box_type=0;bool names=true,distance=true;float64 max_distance=60.0;
};
struct Settings {
 bool enabled=true;int64 toggle_key=0;
 Group mob,item,world;
 bool enemies=true,teammates=true,health=true,head=true;
 float64 text_px=16.0,box_thickness=1.4;
 color box_color=color(255,92,72,240),team_color=color(72,214,255,240),name_color=color(255,255,255,245);
 bool skeleton=true;float64 skeleton_distance=60.0;color skeleton_color=color(255,255,255,215);
 bool item_packs=true,item_consumables=true,item_keys=true,item_objective=true,item_artifacts=true,item_containers=true;
 bool states=true,item_terminals=true;color terminal_color=color(110,200,255,235);
 bool map=true,map_enemies=true,map_states=true,map_items=true,map_containers=false,map_terminals=true,map_names=true;float64 map_size=4.0,map_names_from=8.0;color map_enemy_color=color(255,80,80,245),map_asleep_color=color(150,200,255,235);
 bool melee_aim=false;float64 melee_aim_fov=35.0,melee_aim_extra=1.5;int64 melee_aim_part=0;
 bool dmg_preview=true,melee_release=false,melee_release_weak=false,melee_release_kill=false;float64 melee_release_at=100.0;
 bool watermark=false;
 bool no_fog=false;
 bool auto_hack=false;
 bool tracer=true,tracer_damage=true;float64 tracer_seconds=3.0,tracer_thickness=1.5;color tracer_color=color(255,214,70,235),tracer_hit_color=color(255,72,72,245);
 bool hidden=true;color hidden_color=color(150,156,170,215);
 bool item_contents=true,item_locks=true,item_zones=true,item_bulkheads=true;
 bool item_hide_empty=true;
 bool weak_text=true;color weak_color=color(255,222,70,245);
 bool item_spitters=true,map_spitters=true;color spitter_color=color(190,255,70,235);
 bool item_doors=true,item_scans=true;color door_color=color(255,150,90,235),scan_color=color(120,255,170,235);
 color pack_color=color(96,230,140,240),consumable_color=color(255,214,92,240),key_color=color(255,150,60,245);
 color objective_color=color(230,120,255,245),artifact_color=color(150,170,255,230),artifact_bold_color=color(255,196,92,240),artifact_aggr_color=color(255,96,200,245),container_color=color(170,180,190,215);
 int64 theme=0;
 bool aim=false,aim_silent=false,aim_silent_lead=true,aim_sticky=false,aim_visible=true,aim_exposed=true,aim_draw_fov=true,aim_draw_target=true;
 int64 aim_key=0,aim_key_mode=0,aim_part=0,aim_priority=0,aim_cal_yaw=0,aim_cal_pitch=0;
 float64 aim_fov=10.0,aim_silent_fov=40.0,aim_smooth=3.0,aim_distance=150.0,aim_reaction=0.0,aim_switch=0.0;
 color aim_fov_color=color(255,255,255,70),aim_target_color=color(255,80,80,240);
 bool rcs=false;float64 rcs_vertical=100.0,rcs_horizontal=100.0,rcs_smooth=1.0,rcs_random=0.0;int64 rcs_start_after=0;
};
Settings default_settings(){Settings s;s.mob.max_distance=150.0;s.item.max_distance=40.0;s.world.max_distance=60.0;return s;}
Settings settings=default_settings();
bool is_pickup(int64 kind){return kind<=ITEM_ARTIFACT;}
bool any_item_shown(){
 return settings.item_packs||settings.item_consumables||settings.item_keys||settings.item_objective||settings.item_artifacts||
        settings.item_containers||settings.item_terminals||settings.item_doors||settings.item_scans||settings.item_bulkheads||settings.item_spitters;
}
uint64 le(const std::vector<uint8>& b,uint64 at,uint64 n){
 if(n>8||at>b.size()||n>b.size()-at)return 0;uint64 v=0;
 for(uint64 i=0;i<n;i+=1)v|=static_cast<uint64>(b[at+i])<<(8*i);return v;
}
bool addr_ok(uint64 p){return p>=0x10000&&p<=0x00007fffffffffffULL;}
bool pointer(uint64 p){return addr_ok(p)&&(p&7)==0;}
int64 sx32(uint64 v){v&=0xffffffffULL;return v>=0x80000000ULL?static_cast<int64>(v)-4294967296:static_cast<int64>(v);}
bool finite(float64 v){return v==v&&v<=1000000000000.0&&v>=-1000000000000.0;}
bool f32(uint64 bits,float64& out){
 if((bits&0x7f800000)==0x7f800000)return false;
 uint64 e=(bits>>23)&255,m=bits&0x7fffff;
 float64 v=static_cast<float64>(e==0?m:m+0x800000);int64 p=e==0?-149:static_cast<int64>(e)-150;
 uint64 n=static_cast<uint64>(p<0?-p:p);float64 scale=p<0?0.5:2.0;
 while(n!=0){if((n&1)!=0)v*=scale;n>>=1;if(n!=0)scale*=scale;}
 out=(bits&0x80000000)!=0?-v:v;return finite(out);
}
float64 f32_at(const std::vector<uint8>& b,uint64 at,float64 fallback){float64 v=0;return f32(le(b,at,4),v)?v:fallback;}
uint64 f32_bits(float64 v){
 if(!(v==v))return 0x7fc00000;uint64 sign=0;if(v<0){sign=0x80000000;v=-v;}
 if(v==0)return sign;
 int64 e=0;while(v>=2.0&&e<200){v*=0.5;e+=1;}while(v<1.0&&e>-200){v*=2.0;e-=1;}
 uint64 man=static_cast<uint64>((v-1.0)*8388608.0+0.5);if(man>=8388608){man=0;e+=1;}
 if(e<-126)return sign;if(e>127)return sign|0x7f7fffff;
 return sign|(static_cast<uint64>(e+127)<<23)|man;
}
std::string utf8_from_utf16(const std::vector<uint8>& b,uint64 chars){
 std::string s="";
 for(uint64 i=0;i<chars;i+=1){
  uint64 c=le(b,i*2,2);
  if(c>=0xd800&&c<0xdc00&&i+1<chars){uint64 d=le(b,i*2+2,2);if(d>=0xdc00&&d<0xe000){c=0x10000+((c-0xd800)<<10)+(d-0xdc00);i+=1;}}
  if(c<0x80)s+=static_cast<char>(c);
  else if(c<0x800){s+=static_cast<char>(0xc0|(c>>6));s+=static_cast<char>(0x80|(c&63));}
  else if(c<0x10000){s+=static_cast<char>(0xe0|(c>>12));s+=static_cast<char>(0x80|((c>>6)&63));s+=static_cast<char>(0x80|(c&63));}
  else{s+=static_cast<char>(0xf0|(c>>18));s+=static_cast<char>(0x80|((c>>12)&63));s+=static_cast<char>(0x80|((c>>6)&63));s+=static_cast<char>(0x80|(c&63));}
 }
 return s;
}
class Mem {
public:
 proc_t p;uint64 pid=0;
 bool open(uint64 id){
  pid=0;try{p=ref_process(static_cast<uint32>(id));if(!p.alive()||p.pid()!=id)return false;}catch(...){return false;}
  pid=id;return true;
 }
 bool alive(){try{return pid!=0&&p.alive()&&p.pid()==pid;}catch(...){return false;}}
 void close(){p=proc_t();pid=0;}
 bool read(uint64 at,uint64 n,std::vector<uint8>& out){
  out.clear();if(!addr_ok(at)||n==0||n>0x1000000||pid==0)return false;
  try{out.resize(n);if(!p.rvm(at,out.data(),static_cast<int64>(n))){out.clear();return false;}return true;}catch(...){out.clear();return false;}
 }
 bool put(uint64 at,uint64 bits,uint64 n){
  if(!addr_ok(at)||n==0||n>8||pid==0)return false;std::vector<uint8> b;b.resize(n);
  for(uint64 i=0;i<n;i+=1)b[i]=static_cast<uint8>((bits>>(i*8))&255);
  try{return p.wvm(at,b.data(),static_cast<int64>(n));}catch(...){return false;}
 }
 uint64 q(uint64 at){std::vector<uint8> b;return read(at,8,b)?le(b,0,8):0;}
 uint64 d(uint64 at){std::vector<uint8> b;return read(at,4,b)?le(b,0,4):0;}
 uint64 u8(uint64 at){std::vector<uint8> b;return read(at,1,b)?le(b,0,1):0;}
 float64 f(uint64 at,float64 fallback){std::vector<uint8> b;return read(at,4,b)?f32_at(b,0,fallback):fallback;}
 std::string cstr(uint64 at,uint64 max){
  std::vector<uint8> b;if(!read(at,max,b)){uint64 room=0x1000-(at&0xfff);if(room>=max||!read(at,room,b))return "";}
  std::string s="";for(uint64 i=0;i<b.size();i+=1){uint8 c=b[i];if(c==0)return s;if(c<32)return "";s+=static_cast<char>(c);}return s;
 }
};
const uint64 IL2_CLASS_IMAGE=0x00,IL2_CLASS_NAME=0x10,IL2_CLASS_NAMESPACE=0x18,IL2_CLASS_BYVAL=0x20,
 IL2_CLASS_ELEMENT=0x40,IL2_CLASS_DECLARING=0x50,IL2_CLASS_PARENT=0x58,IL2_CLASS_GENERIC=0x60,
 IL2_CLASS_SELF=0x78,IL2_CLASS_FIELDS=0x80,IL2_CLASS_STATICS=0xb8,IL2_CLASS_HEAD=0xc0;
const uint64 IL2_FIELD_SIZE=0x20,IL2_FIELD_NAME=0x00,IL2_FIELD_TYPE=0x08,IL2_FIELD_PARENT=0x10,IL2_FIELD_OFFSET=0x18;
const uint64 IL2_ATTR_STATIC=0x10,IL2_ATTR_LITERAL=0x40;
struct Il2Class {uint64 k=0,image=0,parent=0,declaring=0,element=0,generic=0,data=0;std::string name,ns,image_name;};
struct Il2Field {std::string name;int64 offset=0;uint64 type=0,attrs=0,kind=0,data=0;bool is_static=false;};
std::vector<Il2Class> il2_classes;
std::map<std::string,std::vector<uint64>> il2_by_name;
std::map<uint64,uint64> il2_by_class;
std::map<uint64,uint64> il2_by_type_data;
std::map<uint64,std::string> il2_image_names;
std::map<uint64,std::vector<Il2Field>> il2_field_tables;
uint64 il2_field_count_at=0;
uint64 il2_candidates=0,il2_index_us=0,il2_from_tables=0;
std::vector<uint64> il2_tables;
void il2_forget(){
 il2_classes.clear();il2_by_name.clear();il2_by_class.clear();il2_by_type_data.clear();
 il2_image_names.clear();il2_field_tables.clear();il2_field_count_at=0;il2_tables.clear();il2_from_tables=0;
}
bool pe_writable_sections(Mem& m,uint64 base,std::vector<uint64>& out){
 out.clear();std::vector<uint8> dos,nt,sec;
 if(!m.read(base,64,dos)||le(dos,0,2)!=0x5a4d)return false;
 uint64 lf=le(dos,60,4);if(lf<64||lf>4096||!m.read(base+lf,24,nt)||le(nt,0,4)!=0x4550)return false;
 uint64 n=le(nt,6,2),opt=le(nt,20,2);if(n==0||n>96||!m.read(base+lf+24+opt,n*40,sec))return false;
 for(uint64 i=0;i<n;i+=1){
  uint64 vs=le(sec,i*40+8,4),va=le(sec,i*40+12,4),ch=le(sec,i*40+36,4);
  if((ch&0x80000000)!=0&&vs>0){out.push_back(va);out.push_back(vs);}
 }
 return !out.empty();
}
std::string il2_image_name(Mem& m,uint64 img){
 if(il2_image_names.contains(img))return il2_image_names[img];
 std::string s=m.cstr(m.q(img),128);
 if(s.size()<5||s.substr(s.size()-4)!=".dll")s="";
 il2_image_names[img]=s;return s;
}
bool il2_add(Mem& m,uint64 k,const std::vector<uint8>& h){
 if(il2_by_class.contains(k)||h.size()<IL2_CLASS_HEAD||le(h,IL2_CLASS_SELF,8)!=k)return false;
 uint64 img=le(h,IL2_CLASS_IMAGE,8),np=le(h,IL2_CLASS_NAME,8);
 if(!pointer(img)||!addr_ok(np))return false;
 std::string iname=il2_image_name(m,img);if(iname.empty())return false;
 Il2Class c;c.k=k;c.image=img;c.image_name=iname;
 c.parent=le(h,IL2_CLASS_PARENT,8);c.declaring=le(h,IL2_CLASS_DECLARING,8);c.element=le(h,IL2_CLASS_ELEMENT,8);
 c.generic=le(h,IL2_CLASS_GENERIC,8);c.data=le(h,IL2_CLASS_BYVAL,8);
 c.name=m.cstr(np,256);if(c.name.empty())return false;
 uint64 nsp=le(h,IL2_CLASS_NAMESPACE,8);if(addr_ok(nsp))c.ns=m.cstr(nsp,256);
 il2_classes.push_back(c);uint64 at=il2_classes.size();il2_by_class[k]=at;
 std::vector<uint64> same;if(il2_by_name.contains(c.name))same=il2_by_name[c.name];
 same.push_back(at-1);il2_by_name[c.name]=same;
 if(c.data!=0&&c.generic==0&&!il2_by_type_data.contains(c.data))il2_by_type_data[c.data]=k;
 return true;
}
bool il2_try(Mem& m,uint64 k){
 if(!pointer(k)||il2_by_class.contains(k))return false;
 std::vector<uint8> h;return m.read(k,IL2_CLASS_HEAD,h)&&il2_add(m,k,h);
}
void il2_follow_links(Mem& m,uint64 from){
 for(uint64 i=from;i<il2_classes.size();i+=1){
  uint64 p=il2_classes[i].parent,d=il2_classes[i].declaring,e=il2_classes[i].element;
  il2_try(m,p);il2_try(m,d);il2_try(m,e);
 }
}
void il2_scan_tables(Mem& m,const std::vector<uint64>& others){
 std::vector<uint8> b;uint64 before=il2_classes.size();
 for(uint64 i=0;i<others.size()&&il2_tables.size()<4;i+=1){
  if(!m.read(others[i],0x80,b))continue;uint64 n=0,z=0;
  for(uint64 j=0;j<16;j+=1){uint64 v=le(b,j*8,8);if(v==0)z+=1;else if(il2_by_class.contains(v))n+=1;}
  if(n>=8&&n+z==16)il2_tables.push_back(others[i]);
 }
 for(uint64 t=0;t<il2_tables.size();t+=1){
  uint64 at=0,bad=0;
  while(bad<64&&at<2000000){
   if(!m.read(il2_tables[t]+at*8,0x1000,b))break;
   for(uint64 j=0;j<0x200&&bad<64;j+=1){
    uint64 v=le(b,j*8,8);at+=1;
    if(v==0||il2_by_class.contains(v)||il2_try(m,v))bad=0;else bad+=1;
   }
  }
 }
 il2_from_tables=il2_classes.size()-before;
}
bool il2_index(Mem& m,uint64 ga_base,uint64 ga_size){
 uint64 t0=static_cast<uint64>(mono_us());
 std::vector<uint64> secs;if(!pe_writable_sections(m,ga_base,secs))return false;
 std::map<uint64,uint64> cand;std::vector<uint64> order;std::vector<uint8> b;
 for(uint64 s=0;s+1<secs.size();s+=2){
  uint64 va=secs[s],vs=secs[s+1];
  for(uint64 off=0;off<vs;off+=0x100000){
   uint64 n=vs-off;if(n>0x100000)n=0x100000;n-=n%8;
   if(n==0||!m.read(ga_base+va+off,n,b))continue;
   for(uint64 i=0;i+8<=b.size();i+=8){
    uint64 v=le(b,i,8);
    if(!pointer(v)||(v>=ga_base&&v<ga_base+ga_size)||cand.contains(v)||il2_by_class.contains(v))continue;
    cand[v]=1;order.push_back(v);
   }
  }
 }
 il2_candidates=order.size();
 std::vector<uint8> h;std::vector<uint64> others;
 for(uint64 i=0;i<order.size();i+=1){if(m.read(order[i],IL2_CLASS_HEAD,h)&&il2_add(m,order[i],h))continue;others.push_back(order[i]);}
 il2_follow_links(m,0);
 uint64 known=il2_classes.size();il2_tables.clear();il2_scan_tables(m,others);il2_follow_links(m,known);
 il2_index_us=static_cast<uint64>(mono_us())-t0;
 return !il2_classes.empty();
}
uint64 il2_walk_fields(Mem& m,uint64 k,uint64 arr,uint64 cap){
 std::vector<uint8> b;uint64 n=0;
 while(n<cap){
  if(!m.read(arr+n*IL2_FIELD_SIZE,16*IL2_FIELD_SIZE,b)){if(!m.read(arr+n*IL2_FIELD_SIZE,IL2_FIELD_SIZE,b))return n;}
  uint64 got=b.size()/IL2_FIELD_SIZE;
  for(uint64 j=0;j<got&&n<cap;j+=1){if(le(b,j*IL2_FIELD_SIZE+IL2_FIELD_PARENT,8)!=k)return n;n+=1;}
 }
 return n;
}
bool il2_detect_layout(Mem& m){
 std::vector<uint64> at;at.push_back(0x11c);at.push_back(0x120);
 std::vector<uint64> hits;hits.push_back(0);hits.push_back(0);uint64 tried=0;
 std::vector<uint8> b;
 for(uint64 i=0;i<il2_classes.size()&&tried<200;i+=1){
  uint64 k=il2_classes[i].k;if(!m.read(k,0x130,b))continue;
  uint64 arr=le(b,IL2_CLASS_FIELDS,8);if(!pointer(arr))continue;
  uint64 w=il2_walk_fields(m,k,arr,1024);if(w==0||w>=1024)continue;tried+=1;
  for(uint64 j=0;j<at.size();j+=1)if(le(b,at[j],2)==w)hits[j]+=1;
 }
 uint64 best=0;for(uint64 j=1;j<at.size();j+=1)if(hits[j]>hits[best])best=j;
 if(tried<5||hits[best]*10<tried*8)return false;
 il2_field_count_at=at[best];return true;
}
std::vector<Il2Field> il2_no_fields;
const std::vector<Il2Field>& il2_fields(Mem& m,uint64 k){
 if(il2_field_tables.contains(k))return il2_field_tables[k];
 std::vector<Il2Field> list;uint64 arr=m.q(k+IL2_CLASS_FIELDS);
 {std::vector<uint8> pb;if(!m.read(k,8,pb)||(pointer(arr)&&!m.read(arr,8,pb)))return il2_no_fields;}
 uint64 n=il2_field_count_at!=0?(m.d(k+il2_field_count_at)&0xffff):il2_walk_fields(m,k,arr,1024);
 std::vector<uint8> fb,tb;
 if(n>0&&n<4096&&pointer(arr)&&m.read(arr,n*IL2_FIELD_SIZE,fb)){
  for(uint64 i=0;i<n;i+=1){
   uint64 at=i*IL2_FIELD_SIZE;if(le(fb,at+IL2_FIELD_PARENT,8)!=k)break;
   Il2Field f;f.name=m.cstr(le(fb,at+IL2_FIELD_NAME,8),256);f.offset=sx32(le(fb,at+IL2_FIELD_OFFSET,4));
   f.type=le(fb,at+IL2_FIELD_TYPE,8);
   if(addr_ok(f.type)&&m.read(f.type,16,tb)){uint64 bits=le(tb,8,4);f.attrs=bits&0xffff;f.kind=(bits>>16)&255;f.data=le(tb,0,8);}
   f.is_static=(f.attrs&IL2_ATTR_STATIC)!=0;
   if(!f.name.empty())list.push_back(f);
  }
 }
 il2_field_tables[k]=list;return il2_field_tables[k];
}
bool il2_field_offset(Mem& m,uint64 k,const std::string& name,int64& offset,bool& is_static){
 for(uint64 depth=0;depth<24&&pointer(k);depth+=1){
  const std::vector<Il2Field>& fs=il2_fields(m,k);
  for(uint64 i=0;i<fs.size();i+=1){
   if(fs[i].name!=name||(fs[i].attrs&IL2_ATTR_LITERAL)!=0||fs[i].offset<0)continue;
   offset=fs[i].offset;is_static=fs[i].is_static;return true;
  }
  k=m.q(k+IL2_CLASS_PARENT);
 }
 return false;
}
bool il2_offset(Mem& m,uint64 k,const std::string& name,uint64& out){
 int64 o=0;bool st=false;if(!il2_field_offset(m,k,name,o,st)||st)return false;out=static_cast<uint64>(o);return true;
}
uint64 il2_static_addr(Mem& m,uint64 k,const std::string& name){
 int64 o=0;bool st=false;if(!il2_field_offset(m,k,name,o,st)||!st)return 0;
 uint64 data=m.q(k+IL2_CLASS_STATICS);return pointer(data)?data+static_cast<uint64>(o):0;
}
std::vector<uint64> il2_find(const std::string& ns,const std::string& name,bool generics){
 std::vector<uint64> out;if(!il2_by_name.contains(name))return out;
 std::vector<uint64> at=il2_by_name[name];
 for(uint64 i=0;i<at.size();i+=1){
  uint64 j=at[i];if(j>=il2_classes.size())continue;
  if(!generics&&il2_classes[j].generic!=0)continue;
  if(ns=="*"||il2_classes[j].ns==ns)out.push_back(il2_classes[j].k);
 }
 return out;
}
uint64 il2_find_one(const std::string& ns,const std::string& name){
 std::vector<uint64> v=il2_find(ns,name,false);return v.size()==1?v[0]:0;
}
std::string il2_class_name(Mem& m,uint64 k){
 if(il2_by_class.contains(k))return il2_classes[il2_by_class[k]-1].name;
 return m.cstr(m.q(k+IL2_CLASS_NAME),256);
}
uint64 il2_class_of(Mem& m,uint64 obj){return pointer(obj)?m.q(obj):0;}
bool il2_is(Mem& m,uint64 k,uint64 base){
 for(uint64 depth=0;depth<32&&pointer(k);depth+=1){if(k==base)return true;k=m.q(k+IL2_CLASS_PARENT);}
 return false;
}
struct Target {
 uint64 id=0,handle=0,head=0,hier=0;int64 kind=0,lo=0,head_limb=-1,state=0;
 float64 x=0,y=0,z=0,height=1.8,width=0.8,hp=0,hp_max=0,hdx=0,hdy=0,hdz=0,bx0=0,by0=0,bz0=0,bx1=0,by1=0,bz1=0,yc=1,ys=0;
 bool has_head=false,has_bounds=false;std::vector<int64> par,limb,limb_parent,limb_node,run,node_at;std::string name;
 std::vector<int64> weak;std::vector<float64> weak_multi,weak_off;
};
struct Item {uint64 id=0;int64 kind=0,count=1;float64 x=0,y=0,z=0,bw=0,bh=0,bz0=0,bz1=0,yc=1,ys=0;std::string name;std::vector<float64> corner;};
struct Shared {
 float64 win_x=0,win_y=0,win_w=0,win_h=0;
 uint64 pid=0,frame=0,scan_us=0,paint_us=0,drawn=0,view=0,enemies=0,teammates=0,classes=0,index_us=0,pickups=0,boxes=0,item_us=0,items_drawn=0;
 std::vector<Target> targets;std::vector<Item> items;
 std::string status="Waiting for the game";bool problem=false;
};
mutex gate;Shared shared;
Shared read_shared(){lock_guard g=lock_guard(gate);return shared;}
void set_status(const std::string& s){lock_guard g=lock_guard(gate);shared.status=s;shared.problem=false;}
void set_problem(const std::string& s){lock_guard g=lock_guard(gate);shared.status=s;shared.problem=true;}
const int64 KIND_ENEMY=0,KIND_TEAMMATE=1;
const uint64 NATIVE_PTR=0x10;
const uint64 BOXCOLLIDER_CENTER=0x70;
const uint64 COMPONENT_GAMEOBJECT=0x30;
const uint64 GAMEOBJECT_COMPONENTS=0x30,GAMEOBJECT_NAME=0x60;
const uint64 TRANSFORM_ACCESS=0x38;
const uint64 HIERARCHY_TRS=0x18,HIERARCHY_PARENTS=0x20,TRS_SIZE=0x30;
const uint64 CAMERA_WORLD_TO_CLIP=0x2e4,CAMERA_POSITION=0x42c;
uint64 ga_base=0,ga_size=0,next_index_us=0;
uint64 kAgent=0,kPlayer=0,kEnemy=0,kPlayerManager=0,kCameraManager=0,kCameraController=0;
int64 sRegistry=-1,sPlayerManager=-1,sCameraManager=-1;
uint64 oPosition=0,oPlayerAlive=0,oPlayerDamage=0,oEnemyAlive=0,oEnemyDamage=0,oEnemyHead=0,oLocalPlayer=0,oCurrentCam=0,oCamera=0,oAgentSpan=0;
std::map<uint64,int64> kind_by_class;
std::map<uint64,uint64> dict_entries_at,dict_count_at;
std::map<uint64,uint64> hp_at,hp_max_at;
std::map<uint64,std::string> name_by_agent;std::map<uint64,uint64> head_by_agent;
std::string base_name(const std::string& n){uint64 cut=0;for(uint64 j=0;j<n.size();j+=1)if(n[j]=='/'||n[j]=='\\')cut=j+1;return n.substr(cut);}
std::string lower_ascii(const std::string& s){std::string o="";for(uint64 i=0;i<s.size();i+=1){char c=s[i];if(c>='A'&&c<='Z')c=static_cast<char>(c+32);o+=c;}return o;}
uint64 ga_modules=0;
bool find_game_assembly(Mem& m){
 ga_base=0;ga_size=0;std::vector<module_info_t> mods=m.p.get_module_list();ga_modules=mods.size();
 for(uint64 i=0;i<mods.size();i+=1)if(lower_ascii(base_name(mods[i].name()))=="gameassembly.dll")ga_base=mods[i].base();
 std::vector<uint8> dos,nt;if(ga_base==0||!m.read(ga_base,64,dos)||!m.read(ga_base+le(dos,60,4),88,nt)){ga_base=0;return false;}
 ga_size=le(nt,80,4);return ga_size!=0;
}
bool paged_out(Mem& m,uint64 k){
 uint64 arr=m.q(k+IL2_CLASS_FIELDS);std::vector<uint8> b;
 if(!m.read(k,8,b)||(pointer(arr)&&!m.read(arr,8,b))){set_problem("Game memory is paged out: free some RAM, bring the game to the front");return true;}
 return false;
}
bool need_field(Mem& m,uint64 k,const std::string& cls,const std::string& f,uint64& out){
 if(il2_offset(m,k,f,out))return true;if(!paged_out(m,k))set_problem("Field "+cls+"."+f+" not found (game update?)");return false;
}
bool need_static(Mem& m,uint64 k,const std::string& cls,const std::string& f,int64& out){
 bool st=false;if(il2_field_offset(m,k,f,out,st)&&st)return true;if(!paged_out(m,k))set_problem("Static "+cls+"."+f+" not found (game update?)");return false;
}
uint64 read_static(Mem& m,uint64 k,int64 at){uint64 data=m.q(k+IL2_CLASS_STATICS);return pointer(data)?m.q(data+static_cast<uint64>(at)):0;}
uint64 max_u(uint64 a,uint64 b){return a>b?a:b;}
bool game_resolve(Mem& m){
 if(ga_base==0&&!find_game_assembly(m)){
  if(ga_modules==0)set_problem("PCX cannot read the game (no module list): restart PCX; if it stays, restart the game");
  else set_status("Waiting for GameAssembly.dll");
  return false;
 }
 if(kAgent==0||kPlayer==0||kEnemy==0||kPlayerManager==0||kCameraManager==0||kCameraController==0){
  uint64 now=static_cast<uint64>(mono_us());if(now<next_index_us)return false;next_index_us=now+5000000;
  if(!il2_index(m,ga_base,ga_size)){set_status("Waiting for the game's classes");return false;}
  if(il2_field_count_at==0)il2_detect_layout(m);
  kAgent=il2_find_one("Agents","Agent");kPlayer=il2_find_one("Player","PlayerAgent");kEnemy=il2_find_one("Enemies","EnemyAgent");
  kPlayerManager=il2_find_one("Player","PlayerManager");kCameraManager=il2_find_one("","CameraManager");kCameraController=il2_find_one("","CameraController");
  if(kAgent==0||kPlayer==0||kEnemy==0||kPlayerManager==0||kCameraManager==0||kCameraController==0){set_status("Waiting for the game's classes (menu or loading?)");return false;}
 }
 if(!need_static(m,kAgent,"Agent","m_agentRegistry",sRegistry)||!need_static(m,kPlayerManager,"PlayerManager","Current",sPlayerManager)||
    !need_static(m,kCameraManager,"CameraManager","Current",sCameraManager))return false;
 if(!need_field(m,kAgent,"Agent","m_position",oPosition)||!need_field(m,kPlayer,"PlayerAgent","m_alive",oPlayerAlive)||
    !need_field(m,kPlayer,"PlayerAgent","Damage",oPlayerDamage)||!need_field(m,kEnemy,"EnemyAgent","m_alive",oEnemyAlive)||
    !need_field(m,kEnemy,"EnemyAgent","Damage",oEnemyDamage)||!need_field(m,kEnemy,"EnemyAgent","m_headLimb",oEnemyHead)||
    !need_field(m,kPlayerManager,"PlayerManager","m_localPlayerAgentInLevel",oLocalPlayer)||
    !need_field(m,kCameraManager,"CameraManager","m_currentCam",oCurrentCam)||!need_field(m,kCameraController,"CameraController","m_camera",oCamera))return false;
 oAgentSpan=max_u(max_u(max_u(oPosition+12,oPlayerAlive+1),max_u(oPlayerDamage+8,oEnemyAlive+1)),max_u(oEnemyDamage+8,oEnemyHead+8));
 {lock_guard g=lock_guard(gate);shared.classes=il2_classes.size();shared.index_us=il2_index_us;}
 return true;
}
int64 agent_kind(Mem& m,uint64 k){
 if(kind_by_class.contains(k))return kind_by_class[k];
 int64 kind=-1;if(il2_is(m,k,kEnemy))kind=KIND_ENEMY;else if(il2_is(m,k,kPlayer))kind=KIND_TEAMMATE;
 kind_by_class[k]=kind;return kind;
}
bool transform_position(Mem& m,uint64 tr,float64& x,float64& y,float64& z){
 std::vector<uint8> b;if(!pointer(tr)||!m.read(tr+TRANSFORM_ACCESS,16,b))return false;uint64 h=le(b,0,8);int64 idx=sx32(le(b,8,4));
 std::vector<uint8> hb;if(!pointer(h)||idx<0||!m.read(h+HIERARCHY_TRS,16,hb))return false;uint64 trs=le(hb,0,8),par=le(hb,8,8);
 if(!addr_ok(trs)||!addr_ok(par))return false;
 std::vector<uint8> e;if(!m.read(trs+static_cast<uint64>(idx)*TRS_SIZE,TRS_SIZE,e))return false;
 x=f32_at(e,0,0);y=f32_at(e,4,0);z=f32_at(e,8,0);
 for(uint64 g=0;g<64;g+=1){
  int64 p=sx32(m.d(par+static_cast<uint64>(idx)*4));if(p<0)return true;
  if(!m.read(trs+static_cast<uint64>(p)*TRS_SIZE,TRS_SIZE,e))return false;
  float64 qx=f32_at(e,16,0),qy=f32_at(e,20,0),qz=f32_at(e,24,0),qw=f32_at(e,28,1),sx=f32_at(e,32,1),sy=f32_at(e,36,1),sz=f32_at(e,40,1);
  float64 vx=x*sx,vy=y*sy,vz=z*sz;
  float64 tx=2*(qy*vz-qz*vy),ty=2*(qz*vx-qx*vz),tz=2*(qx*vy-qy*vx);
  x=vx+qw*tx+(qy*tz-qz*ty)+f32_at(e,0,0);y=vy+qw*ty+(qz*tx-qx*tz)+f32_at(e,4,0);z=vz+qw*tz+(qx*ty-qy*tx)+f32_at(e,8,0);
  idx=p;
 }
 return true;
}
uint64 component_transform(Mem& m,uint64 managed){
 uint64 nat=pointer(managed)?m.q(managed+NATIVE_PTR):0;uint64 go=pointer(nat)?m.q(nat+COMPONENT_GAMEOBJECT):0;
 uint64 comps=pointer(go)?m.q(go+GAMEOBJECT_COMPONENTS):0;return pointer(comps)?m.q(comps+8):0;
}
std::string enemy_name(const std::string& go){
 std::string s=go;uint64 at=s.find("(Clone)");if(at!=std::string::npos)s=s.substr(0,at);
 at=s.find("_GeneratedPrefab");if(at!=std::string::npos)s=s.substr(0,at);
 std::vector<std::string> parts;uint64 start=0;
 while(start<=s.size()){uint64 end=s.find("_",start);if(end==std::string::npos)end=s.size();if(end>start)parts.push_back(s.substr(start,end-start));start=end+1;}
 if(parts.empty())return "Enemy";
 if(parts.size()>1){std::string mod=lower_ascii(parts[1]);
  if(mod=="big"||mod=="shadow"||mod=="nightmare"||mod=="boss"||mod=="child"||mod=="infected"){std::string cap="";char c0=parts[1][0];if(c0>='a'&&c0<='z')c0=static_cast<char>(c0-32);cap+=c0;cap+=parts[1].substr(1);return cap+" "+parts[0];}}
 return parts[0];
}
std::string agent_name(Mem& m,uint64 native,int64 kind){
 if(name_by_agent.contains(native))return name_by_agent[native];
 std::string n="Teammate";
 uint64 go=pointer(native)?m.q(native+COMPONENT_GAMEOBJECT):0;std::string gn="";if(pointer(go))gn=m.cstr(m.q(go+GAMEOBJECT_NAME),128);
 if(kind==KIND_ENEMY)n=enemy_name(gn);
 else{uint64 at=gn.find(" : ");if(at!=std::string::npos&&at+3<gn.size())n=gn.substr(at+3);}
 if(name_by_agent.size()>4096)name_by_agent.clear();
 name_by_agent[native]=n;return n;
}
void read_health(Mem& m,uint64 dmg,float64& hp,float64& hp_max){
 hp=0;hp_max=0;uint64 k=il2_class_of(m,dmg);if(!pointer(k))return;
 if(!hp_at.contains(k)){
  uint64 a=0,b=0;
  if(!il2_offset(m,k,"<Health>k__BackingField",a)&&!il2_offset(m,k,"Health",a))a=0;
  if(!il2_offset(m,k,"<HealthMax>k__BackingField",b)&&!il2_offset(m,k,"HealthMax",b))b=0;
  hp_at[k]=a;hp_max_at[k]=b;
 }
 uint64 a=hp_at[k],b=hp_max_at[k];if(a==0||b==0)return;
 hp=m.f(dmg+a,0);hp_max=m.f(dmg+b,0);if(hp_max<=0||hp_max>1000000){hp=0;hp_max=0;}
}
std::map<uint64,uint64> limb_transform;
std::map<uint64,float64> limb_weak;uint64 oLimbType=0,oLimbMulti=0,oLimbGone=0,oLimbHealth=0;bool limb_fields_tried=false;
float64 weak_multiplier(Mem& m,uint64 L){
 if(limb_weak.contains(L))return limb_weak[L];
 if(!limb_fields_tried){
  limb_fields_tried=true;uint64 k=il2_class_of(m,L);
  if(!il2_offset(m,k,"m_type",oLimbType))oLimbType=0;if(!il2_offset(m,k,"m_weakspotDamageMulti",oLimbMulti))oLimbMulti=0;
  if(!il2_offset(m,k,"<IsDestroyed>k__BackingField",oLimbGone))oLimbGone=0;
  if(!il2_offset(m,k,"m_health",oLimbHealth))oLimbHealth=0;
 }
 float64 v=0;
 if(oLimbType!=0&&oLimbMulti!=0&&m.u8(L+oLimbType)==1){v=m.f(L+oLimbMulti,0);if(!(v>1.001&&v<1000))v=0;}
 if(limb_weak.size()>20000)limb_weak.clear();
 limb_weak[L]=v;return v;
}
std::map<uint64,float64> limb_mul;uint64 oLimbArmor=0;bool limb_armor_tried=false;
float64 limb_multiplier(Mem& m,uint64 L){
 if(limb_mul.contains(L))return limb_mul[L];
 float64 v=weak_multiplier(m,L);
 if(!limb_armor_tried){limb_armor_tried=true;if(!il2_offset(m,il2_class_of(m,L),"m_armorDamageMulti",oLimbArmor))oLimbArmor=0;}
 if(!(v>0)){
  v=1.0;
  if(oLimbType!=0&&oLimbArmor!=0&&m.u8(L+oLimbType)==2){v=m.f(L+oLimbArmor,1.0);if(!(v>=0&&v<1000))v=1.0;}
 }
 if(limb_mul.size()>20000)limb_mul.clear();
 limb_mul[L]=v;return v;
}
uint64 oDamageLimbs=0;
struct Rig {uint64 hier=0;std::vector<int64> limb,node_parent,limb_node,limb_parent,run,node_at;};
std::map<uint64,int64> rig_seen;std::vector<Rig> rigs;
const int64 RIG_MAX_NODES=400,RIG_RUN_GAP=8;
bool build_rig(Mem& m,uint64 hier,const std::vector<int64>& limb,Rig& r){
 uint64 par=m.q(hier+HIERARCHY_PARENTS);if(!addr_ok(par))return false;
 std::map<int64,int64> have;std::vector<int64> node,up;
 for(uint64 i=0;i<limb.size();i+=1){
  int64 c=limb[i];
  for(uint64 g=0;g<64;g+=1){
   if(have.contains(c))break;
   have[c]=1;node.push_back(c);int64 p=sx32(m.d(par+static_cast<uint64>(c)*4));up.push_back(p);
   if(p<0||p==c)break;
   c=p;
  }
  if(static_cast<int64>(node.size())>RIG_MAX_NODES)return false;
 }
 uint64 n=node.size();std::vector<int64> order;
 for(uint64 i=0;i<n;i+=1){
  order.push_back(static_cast<int64>(i));uint64 j=i;
  while(j>0&&node[static_cast<uint64>(order[j-1])]>node[static_cast<uint64>(order[j])]){int64 t=order[j-1];order[j-1]=order[j];order[j]=t;j-=1;}
 }
 std::map<int64,int64> place;for(uint64 i=0;i<n;i+=1)place[node[static_cast<uint64>(order[i])]]=static_cast<int64>(i);
 r.hier=hier;r.limb=limb;
 int64 first=0,last=-1000000,offset=0;
 for(uint64 i=0;i<n;i+=1){
  int64 idx=node[static_cast<uint64>(order[i])],p=up[static_cast<uint64>(order[i])];
  int64 pp=-1;if(p>=0&&p!=idx&&place.contains(p))pp=place[p];
  r.node_parent.push_back(pp);
  if(i==0||idx-last>RIG_RUN_GAP){
   if(i>0){r.run.push_back(first);r.run.push_back(last-first+1);r.run.push_back(offset);offset+=(last-first+1)*static_cast<int64>(TRS_SIZE);}
   first=idx;
  }
  r.node_at.push_back(offset+(idx-first)*static_cast<int64>(TRS_SIZE));last=idx;
 }
 if(n>0){r.run.push_back(first);r.run.push_back(last-first+1);r.run.push_back(offset);}
 std::map<int64,int64> limb_of;
 for(uint64 i=0;i<limb.size();i+=1){int64 at=place[limb[i]];r.limb_node.push_back(at);limb_of[at]=static_cast<int64>(i);}
 for(uint64 i=0;i<limb.size();i+=1){
  int64 above=-1,c=r.node_parent[static_cast<uint64>(r.limb_node[i])];
  for(uint64 g=0;g<64&&c>=0&&above<0;g+=1){if(limb_of.contains(c))above=limb_of[c];else c=r.node_parent[static_cast<uint64>(c)];}
  r.limb_parent.push_back(above);
 }
 return true;
}
bool read_limbs(Mem& m,uint64 dmg,uint64 head_limb,Target& t){
 if(oDamageLimbs==0||!pointer(dmg))return false;
 uint64 arr=m.q(dmg+oDamageLimbs);if(!pointer(arr))return false;
 uint64 n=m.d(arr+0x18);if(n<2||n>48)return false;
 std::vector<uint8> lb;if(!m.read(arr+0x20,n*8,lb))return false;
 uint64 hier=0;std::vector<uint8> b;
 for(uint64 i=0;i<n;i+=1){
  uint64 L=le(lb,i*8,8);if(!pointer(L))return false;
  if(!limb_transform.contains(L)){if(limb_transform.size()>20000)limb_transform.clear();limb_transform[L]=component_transform(m,L);}
  uint64 tr=limb_transform[L];if(!pointer(tr)||!m.read(tr+TRANSFORM_ACCESS,16,b))return false;
  uint64 h=le(b,0,8);int64 idx=sx32(le(b,8,4));if(!pointer(h)||idx<=0)return false;
  if(i==0)hier=h;else if(h!=hier)return false;
  t.limb.push_back(idx);if(L==head_limb)t.head_limb=static_cast<int64>(i);
  float64 wm=weak_multiplier(m,L);
  if(wm>0&&(oLimbGone==0||m.u8(L+oLimbGone)==0)){t.weak.push_back(static_cast<int64>(i));t.weak_multi.push_back(wm);}
 }
 int64 at=-1;if(rig_seen.contains(dmg))at=rig_seen[dmg];
 bool same=at>=0&&static_cast<uint64>(at)<rigs.size();
 if(same){
  const Rig& r=rigs[static_cast<uint64>(at)];same=r.hier==hier&&r.limb.size()==t.limb.size();
  for(uint64 i=0;i<t.limb.size()&&same;i+=1)if(r.limb[i]!=t.limb[i])same=false;
 }
 if(!same){
  if(rigs.size()>3000){rigs.clear();rig_seen.clear();}
  Rig r;if(!build_rig(m,hier,t.limb,r))return false;
  rigs.push_back(r);at=static_cast<int64>(rigs.size())-1;rig_seen[dmg]=at;
 }
 const Rig& r=rigs[static_cast<uint64>(at)];
 t.par=r.node_parent;t.limb_node=r.limb_node;t.run=r.run;t.node_at=r.node_at;t.limb_parent=r.limb_parent;
 t.hier=hier;return true;
}
void trs_apply(const std::vector<uint8>& e,uint64 at,float64& x,float64& y,float64& z){
 float64 qx=f32_at(e,at+16,0),qy=f32_at(e,at+20,0),qz=f32_at(e,at+24,0),qw=f32_at(e,at+28,1);
 float64 vx=x*f32_at(e,at+32,1),vy=y*f32_at(e,at+36,1),vz=z*f32_at(e,at+40,1);
 float64 tx=2*(qy*vz-qz*vy),ty=2*(qz*vx-qx*vz),tz=2*(qx*vy-qy*vx);
 x=vx+qw*tx+(qy*tz-qz*ty)+f32_at(e,at,0);y=vy+qw*ty+(qz*tx-qx*tz)+f32_at(e,at+4,0);z=vz+qw*tz+(qx*ty-qy*tx)+f32_at(e,at+8,0);
}
bool limb_positions(Mem& m,const Target& t,std::vector<float64>& out){
 out.clear();if(t.hier==0||t.par.empty()||t.limb_node.empty()||t.run.size()<3)return false;
 uint64 trs=m.q(t.hier+HIERARCHY_TRS);if(!addr_ok(trs))return false;
 std::vector<uint8> blk,part;
 if(t.run.size()==3){if(!m.read(trs+static_cast<uint64>(t.run[0])*TRS_SIZE,static_cast<uint64>(t.run[1])*TRS_SIZE,blk))return false;}
 else for(uint64 k=0;k+2<t.run.size();k+=3){
  if(!m.read(trs+static_cast<uint64>(t.run[k])*TRS_SIZE,static_cast<uint64>(t.run[k+1])*TRS_SIZE,part))return false;
  for(uint64 j=0;j<part.size();j+=1)blk.push_back(part[j]);
 }
 for(uint64 i=0;i<t.limb_node.size();i+=1){
  uint64 nd=static_cast<uint64>(t.limb_node[i]);if(nd>=t.node_at.size())return false;
  uint64 at=static_cast<uint64>(t.node_at[nd]);if(at+TRS_SIZE>blk.size())return false;
  float64 x=f32_at(blk,at,0),y=f32_at(blk,at+4,0),z=f32_at(blk,at+8,0);
  int64 p=t.par[nd];
  for(uint64 g=0;g<64&&p>=0;g+=1){
   uint64 pa=static_cast<uint64>(t.node_at[static_cast<uint64>(p)]);if(pa+TRS_SIZE>blk.size())return false;
   trs_apply(blk,pa,x,y,z);p=t.par[static_cast<uint64>(p)];
  }
  out.push_back(x);out.push_back(y);out.push_back(z);
 }
 return true;
}
bool limbs_near(const std::vector<float64>& lp,float64 x,float64 y,float64 z){
 if(lp.empty())return false;
 for(uint64 i=0;i+2<lp.size();i+=3){float64 dx=lp[i]-x,dy=lp[i+1]-y,dz=lp[i+2]-z;if(!(dx*dx+dy*dy+dz*dz<64.0))return false;}
 return true;
}
void limb_axis(Target& t,const std::vector<float64>& lp){
 t.yc=1;t.ys=0;float64 n=static_cast<float64>(lp.size()/3);if(n<3)return;
 float64 mx=0,mz=0;for(uint64 i=0;i+2<lp.size();i+=3){mx+=lp[i];mz+=lp[i+2];}mx/=n;mz/=n;
 float64 sxx=0,szz=0,sxz=0;for(uint64 i=0;i+2<lp.size();i+=3){float64 dx=lp[i]-mx,dz=lp[i+2]-mz;sxx+=dx*dx;szz+=dz*dz;sxz+=dx*dz;}
 float64 d=std::sqrt((sxx-szz)*(sxx-szz)+4*sxz*sxz),big=(sxx+szz+d)*0.5,small=(sxx+szz-d)*0.5;
 if(!(big>0.0004)||small*2.2>big)return;
 float64 ang=0.5*std::atan2(2*sxz,sxx-szz);
 t.ys=std::cos(ang);t.yc=std::sin(ang);
}
bool limb_bounds(Target& t,const std::vector<float64>& lp){
 if(!limbs_near(lp,t.x,t.y,t.z))return false;
 float64 x0=1e9,y0=0,z0=1e9,x1=-1e9,y1=-1e9,z1=-1e9;
 for(uint64 i=0;i+2<lp.size();i+=3){
  float64 wx=lp[i]-t.x,dy=lp[i+1]-t.y,wz=lp[i+2]-t.z;float64 dx=wx*t.yc-wz*t.ys,dz=wx*t.ys+wz*t.yc;
  if(dx<x0)x0=dx;if(dx>x1)x1=dx;if(dy<y0)y0=dy;if(dy>y1)y1=dy;if(dz<z0)z0=dz;if(dz>z1)z1=dz;
 }
 float64 pad=0.18;t.bx0=x0-pad;t.bx1=x1+pad;t.bz0=z0-pad;t.bz1=z1+pad;t.by0=y0;t.by1=y1+0.22;t.has_bounds=true;
 t.height=t.by1;
 if(t.head_limb>=0){uint64 h=static_cast<uint64>(t.head_limb)*3;t.has_head=true;t.hdx=lp[h]-t.x;t.hdy=lp[h+1]-t.y;t.hdz=lp[h+2]-t.z;}
 t.weak_off.clear();
 for(uint64 i=0;i<t.weak.size();i+=1){uint64 h=static_cast<uint64>(t.weak[i])*3;t.weak_off.push_back(lp[h]-t.x);t.weak_off.push_back(lp[h+1]-t.y);t.weak_off.push_back(lp[h+2]-t.z);}
 return true;
}
uint64 oEnemyAI=0,oAIMode=0,oHibDetect=0;bool state_tried=false;
int64 enemy_state(Mem& m,uint64 a){
 if(!state_tried){
  state_tried=true;
  if(!il2_offset(m,kEnemy,"AI",oEnemyAI))oEnemyAI=0;
  if(!il2_offset(m,kEnemy,"IsHibernationDetecting",oHibDetect))oHibDetect=0;
 }
 if(oEnemyAI==0)return STATE_UNKNOWN;
 uint64 ai=m.q(a+oEnemyAI);if(!pointer(ai))return STATE_UNKNOWN;
 if(oAIMode==0&&!il2_offset(m,il2_class_of(m,ai),"m_mode",oAIMode)){oAIMode=0;return STATE_UNKNOWN;}
 uint64 mode=m.u8(ai+oAIMode);
 if(mode==4){if(oHibDetect!=0&&m.u8(a+oHibDetect)==1)return STATE_DETECTING;return STATE_ASLEEP;}
 if(mode==1)return STATE_AWAKE;if(mode==3)return STATE_SCOUT;if(mode==2)return STATE_PATROL;
 return STATE_UNKNOWN;
}
atomic_int64 local_agent=atomic_int64(0),shot_data_at=atomic_int64(0);
const int64 MAP_FOCUS_STATE=13;
uint64 kFocus=0,kPageMap=0,kMenuCam=0;
atomic_int64 map_focus_at=atomic_int64(0),map_page=atomic_int64(0),map_cam=atomic_int64(0),map_icon=atomic_int64(0),map_scale_at=atomic_int64(0);
void map_resolve(Mem& m){
 if(kFocus==0)kFocus=il2_find_one("","FocusStateManager");
 if(kPageMap==0)kPageMap=il2_find_one("CellMenu","CM_PageMap");
 if(kMenuCam==0)kMenuCam=il2_find_one("","CM_Camera");
 if(kFocus==0||kPageMap==0||kMenuCam==0)return;
 uint64 fa=il2_static_addr(m,kFocus,"Current"),pa=il2_static_addr(m,kPageMap,"Current"),ca=il2_static_addr(m,kMenuCam,"<Current>k__BackingField");
 uint64 fm=fa!=0?m.q(fa):0,pm=pa!=0?m.q(pa):0,cc=ca!=0?m.q(ca):0;
 uint64 oState=0,oScale=0,oPlayers=0,oCam=0;
 if(!pointer(fm)||!pointer(pm)||!pointer(cc)||!il2_offset(m,kFocus,"m_currentState",oState)||!il2_offset(m,kPageMap,"m_scaleCurrent",oScale)||
    !il2_offset(m,kPageMap,"m_syncedPlayers",oPlayers)||!il2_offset(m,kMenuCam,"m_camera",oCam)){map_focus_at.store(0);return;}
 uint64 cam=m.q(cc+oCam);uint64 nat=pointer(cam)?m.q(cam+NATIVE_PTR):0;
 uint64 arr=m.q(pm+oPlayers);uint64 n=pointer(arr)?m.d(arr+0x18):0;uint64 icon=0;
 for(uint64 i=0;i<n&&i<8&&icon==0;i+=1){
  uint64 it=m.q(arr+0x20+i*8);if(!pointer(it))continue;
  uint64 oLocal=0;if(!il2_offset(m,il2_class_of(m,it),"<IsLocal>k__BackingField",oLocal))continue;
  if(m.u8(it+oLocal)!=0)icon=component_transform(m,it);
 }
 if(!pointer(nat)||!pointer(icon)){map_focus_at.store(0);return;}
 map_page.store(static_cast<int64>(pm));map_cam.store(static_cast<int64>(nat));map_icon.store(static_cast<int64>(icon));
 map_scale_at.store(static_cast<int64>(pm+oScale));map_focus_at.store(static_cast<int64>(fm+oState));
}
bool game_scan(Mem& m,std::vector<Target>& out){
 uint64 pm=read_static(m,kPlayerManager,sPlayerManager);uint64 local=pointer(pm)?m.q(pm+oLocalPlayer):0;
 local_agent.store(static_cast<int64>(pointer(local)?local:0));
 try{map_resolve(m);}catch(...){map_focus_at.store(0);}
 if(!pointer(local)){set_status("Waiting for your player (menu or loading)");return false;}
 uint64 reg=read_static(m,kAgent,sRegistry);uint64 dk=il2_class_of(m,reg);
 if(!pointer(dk)){set_status("Waiting for the agent registry");return false;}
 if(!dict_entries_at.contains(dk)){uint64 e=0,c=0;if(!il2_offset(m,dk,"entries",e))il2_offset(m,dk,"_entries",e);if(!il2_offset(m,dk,"count",c))il2_offset(m,dk,"_count",c);dict_entries_at[dk]=e;dict_count_at[dk]=c;}
 uint64 eo=dict_entries_at[dk],co=dict_count_at[dk];if(eo==0||co==0){set_problem("Agent registry layout not recognized (game update?)");return false;}
 uint64 entries=m.q(reg+eo),count=m.d(reg+co);std::vector<uint8> eb;
 if(count>20000||(count>0&&!m.read(entries+0x20,count*0x18,eb))){set_status("Agent registry unreadable");return false;}
 uint64 enemies=0,mates=0;std::vector<uint8> ab;
 for(uint64 i=0;i<count;i+=1){
  if((le(eb,i*0x18,4)&0x80000000)!=0)continue;uint64 a=le(eb,i*0x18+0x10,8);
  if(!pointer(a)||a==local||!m.read(a,oAgentSpan,ab))continue;
  int64 kind=agent_kind(m,le(ab,0,8));if(kind<0)continue;
  uint64 alive=le(ab,kind==KIND_ENEMY?oEnemyAlive:oPlayerAlive,1);if(alive!=1)continue;
  Target t;t.id=a;t.handle=a;t.kind=kind;t.x=f32_at(ab,oPosition,0);t.y=f32_at(ab,oPosition+4,0);t.z=f32_at(ab,oPosition+8,0);
  if(t.x==0&&t.y==0&&t.z==0)continue;
  uint64 native=le(ab,NATIVE_PTR,8);if(!pointer(native))continue;
  t.name=agent_name(m,native,kind);
  read_health(m,le(ab,kind==KIND_ENEMY?oEnemyDamage:oPlayerDamage,8),t.hp,t.hp_max);
  if(kind==KIND_ENEMY){
   uint64 dmg=le(ab,oEnemyDamage,8);std::vector<float64> lp;
   if(oDamageLimbs==0&&pointer(dmg))il2_offset(m,il2_class_of(m,dmg),"DamageLimbs",oDamageLimbs);
   bool rig=read_limbs(m,dmg,le(ab,oEnemyHead,8),t)&&limb_positions(m,t,lp);if(rig)limb_axis(t,lp);
   if(settings.aim||settings.hidden||settings.tracer||settings.dmg_preview||settings.melee_release||settings.melee_aim)aim_collect(m,a,dmg,le(ab,oEnemyHead,8),t.name);
   if(!(rig&&limb_bounds(t,lp))){t.hier=0;t.par.clear();t.limb.clear();t.limb_parent.clear();t.limb_node.clear();t.run.clear();t.node_at.clear();t.head_limb=-1;if(rig&&pointer(dmg))rig_seen[dmg]=-1;t.weak.clear();t.weak_multi.clear();t.weak_off.clear();}
  }
  if(kind==KIND_ENEMY&&!t.has_bounds){
   if(!head_by_agent.contains(native)){if(head_by_agent.size()>4096)head_by_agent.clear();head_by_agent[native]=component_transform(m,le(ab,oEnemyHead,8));}
   t.head=head_by_agent[native];float64 hx=0,hy=0,hz=0;
   if(t.head!=0&&transform_position(m,t.head,hx,hy,hz)&&hy>t.y+0.2&&hy<t.y+12.0){t.height=hy-t.y+0.3;t.has_head=true;t.hdx=hx-t.x;t.hdy=hy-t.y;t.hdz=hz-t.z;}
  }
  if(kind==KIND_ENEMY){enemies+=1;t.state=enemy_state(m,a);}else{t.height=1.85;mates+=1;}
  t.width=t.height*0.45;if(t.width<0.6)t.width=0.6;
  out.push_back(t);
 }
 {lock_guard g=lock_guard(gate);shared.enemies=enemies;shared.teammates=mates;}
 return true;
}
bool game_position(Mem& m,const Target& t,float64& x,float64& y,float64& z){
 std::vector<uint8> b;if(!m.read(t.handle+oPosition,12,b))return false;
 x=f32_at(b,0,t.x);y=f32_at(b,4,t.y);z=f32_at(b,8,t.z);return !(x==0&&y==0&&z==0);
}
bool game_view(Mem& m,uint64 view,std::vector<float64>& M,std::vector<float64>& cam){
 std::vector<uint8> b;if(!pointer(view)||!m.read(view+CAMERA_WORLD_TO_CLIP,CAMERA_POSITION+12-CAMERA_WORLD_TO_CLIP,b))return false;
 M.clear();for(uint64 i=0;i<16;i+=1)M.push_back(f32_at(b,i*4,0));
 uint64 p=CAMERA_POSITION-CAMERA_WORLD_TO_CLIP;cam.clear();cam.push_back(f32_at(b,p,0));cam.push_back(f32_at(b,p+4,0));cam.push_back(f32_at(b,p+8,0));
 return M[3]!=0||M[7]!=0||M[11]!=0;
}
uint64 game_view_source(Mem& m){
 uint64 cm=read_static(m,kCameraManager,sCameraManager);uint64 cc=pointer(cm)?m.q(cm+oCurrentCam):0;
 uint64 cam=pointer(cc)?m.q(cc+oCamera):0;uint64 nat=pointer(cam)?m.q(cam+NATIVE_PTR):0;return pointer(nat)?nat:0;
}
struct ItemInfo {uint64 item=0,tr=0,state_at=0,ammo_at=0,box_tr=0;int64 kind=0;std::string name;
 float64 bcx=0,bcy=0,bcz=0,bsx=0,bsy=0,bsz=0,px=0,py=0,pz=0;std::vector<float64> corner;};
bool transform_point(Mem& m,uint64 tr,float64& x,float64& y,float64& z){
 std::vector<uint8> b;if(!pointer(tr)||!m.read(tr+TRANSFORM_ACCESS,16,b))return false;uint64 h=le(b,0,8);int64 idx=sx32(le(b,8,4));
 std::vector<uint8> hb;if(!pointer(h)||idx<0||!m.read(h+HIERARCHY_TRS,16,hb))return false;uint64 trs=le(hb,0,8),par=le(hb,8,8);
 if(!addr_ok(trs)||!addr_ok(par))return false;std::vector<uint8> e;
 for(uint64 g=0;g<64;g+=1){
  if(!m.read(trs+static_cast<uint64>(idx)*TRS_SIZE,TRS_SIZE,e))return false;
  trs_apply(e,0,x,y,z);
  int64 p=sx32(m.d(par+static_cast<uint64>(idx)*4));if(p<0)return true;
  idx=p;
 }
 return true;
}
bool item_corners(Mem& m,ItemInfo& e){
 e.corner.clear();if(e.box_tr==0)return false;
 float64 hx=e.bsx*0.5,hy=e.bsy*0.5,hz=e.bsz*0.5;std::vector<float64> p;
 for(uint64 k=0;k<4;k+=1){
  float64 x=e.bcx-hx,y=e.bcy-hy,z=e.bcz-hz;if(k==1)x+=e.bsx;if(k==2)y+=e.bsy;if(k==3)z+=e.bsz;
  if(!transform_point(m,e.box_tr,x,y,z))return false;p.push_back(x);p.push_back(y);p.push_back(z);
 }
 for(uint64 n=0;n<8;n+=1)for(uint64 a=0;a<3;a+=1){
  float64 v=p[a];if((n&1)!=0)v+=p[3+a]-p[a];if((n&2)!=0)v+=p[6+a]-p[a];if((n&4)!=0)v+=p[9+a]-p[a];
  e.corner.push_back(v);
 }
 return true;
}
bool box_corners(Mem& m,uint64 tr,float64 cx,float64 cy,float64 cz,float64 sx,float64 sy,float64 sz,std::vector<float64>& corner){
 corner.clear();if(tr==0)return false;std::vector<float64> p;
 for(uint64 k=0;k<4;k+=1){
  float64 x=cx-sx*0.5,y=cy-sy*0.5,z=cz-sz*0.5;if(k==1)x+=sx;if(k==2)y+=sy;if(k==3)z+=sz;
  if(!transform_point(m,tr,x,y,z))return false;p.push_back(x);p.push_back(y);p.push_back(z);
 }
 for(uint64 n=0;n<8;n+=1)for(uint64 a=0;a<3;a+=1){
  float64 v=p[a];if((n&1)!=0)v+=p[3+a]-p[a];if((n&2)!=0)v+=p[6+a]-p[a];if((n&4)!=0)v+=p[9+a]-p[a];
  corner.push_back(v);
 }
 return true;
}
bool interact_corners(Mem& m,uint64 act,std::vector<float64>& corner){
 corner.clear();uint64 ak=il2_class_of(m,act);if(!pointer(ak))return false;
 uint64 co=class_offset(m,ak,"m_colliderToOwn");uint64 col=co!=0?m.q(act+co):0;uint64 ck=il2_class_of(m,col);
 uint64 cn=pointer(ck)?m.q(col+NATIVE_PTR):0;std::vector<uint8> cb;
 if(!pointer(cn)||il2_class_name(m,ck)!="BoxCollider"||!m.read(cn+BOXCOLLIDER_CENTER,24,cb))return false;
 float64 sx=f32_at(cb,12,0),sy=f32_at(cb,16,0),sz=f32_at(cb,20,0);
 if(!(sx>0.01&&sx<6&&sy>0.01&&sy<6&&sz>0.01&&sz<6))return false;
 return box_corners(m,component_transform(m,col),f32_at(cb,0,0),f32_at(cb,4,0),f32_at(cb,8,0),sx,sy,sz,corner);
}
struct BoxInfo {std::vector<float64> corner;uint64 store=0,list_at=0,core=0,open_at=0,lock_at=0;int64 lock_type=0;float64 x=0,y=0,z=0;bool locker=false;};
uint64 kReplication=0,kPickupSync=0,kCourseNode=0,oNodeMeta=0,next_item_index_us=0,item_cache_until=0,item_tick=0;
int64 sSlots=-1,sAllNodes=-1;bool items_ready=false;
std::map<std::string,uint64> off_cache;
std::map<uint64,int64> slot_item,box_seen;
std::vector<ItemInfo> item_infos;std::map<uint64,int64> act_item;std::vector<BoxInfo> box_infos;
uint64 class_offset(Mem& m,uint64 k,const std::string& f){
 std::string key=std::to_string(k)+":"+f;if(off_cache.contains(key))return off_cache[key];
 uint64 o=0;if(!il2_offset(m,k,f,o))o=0;
 if(off_cache.size()>4000)off_cache.clear();
 off_cache[key]=o;return o;
}
std::string managed_string(Mem& m,uint64 s,uint64 max){
 if(!pointer(s))return "";uint64 n=m.d(s+0x10);if(n==0||n>max)return "";
 std::vector<uint8> b;if(!m.read(s+0x14,n*2,b))return "";return utf8_from_utf16(b,n);
}
int64 item_kind(const std::string& cls){
 if(cls=="ResourcePackPickup")return ITEM_PACK;
 if(cls=="ConsumablePickup_Core")return ITEM_CONSUMABLE;
 if(cls=="KeyItemPickup_Core")return ITEM_KEY;
 if(cls=="ArtifactPickup_Core")return ITEM_ARTIFACT;
 return ITEM_OBJECTIVE;
}
bool items_resolve(Mem& m){
 if(items_ready)return true;
 kReplication=il2_find_one("SNetwork","SNet_Replication");
 kCourseNode=il2_find_one("AIGraph","AIG_CourseNode");
 if(kReplication==0||kCourseNode==0){
  uint64 now=static_cast<uint64>(mono_us());if(now>=next_item_index_us){next_item_index_us=now+5000000;il2_index(m,ga_base,ga_size);}
  return false;
 }
 bool st=false;
 if(!il2_field_offset(m,kReplication,"s_replicatorSlots",sSlots,st)||!st)return false;
 if(!il2_field_offset(m,kCourseNode,"s_allNodes",sAllNodes,st)||!st)return false;
 if(!il2_offset(m,kCourseNode,"MetaData",oNodeMeta))return false;
 items_ready=true;return true;
}
int64 learn_slot(Mem& m,uint64 r){
 uint64 rk=il2_class_of(m,r);if(!pointer(rk))return -1;
 uint64 so=class_offset(m,rk,"m_supplier");if(so==0)return -1;
 uint64 sup=m.q(r+so);uint64 sk=il2_class_of(m,sup);if(!pointer(sk))return -1;
 uint64 po=class_offset(m,sk,"m_provider"),co=class_offset(m,sk,"m_currentState");if(po==0||co==0)return -1;
 uint64 sync=m.q(sup+po);uint64 yk=il2_class_of(m,sync);if(!pointer(yk))return -1;
 if(kPickupSync==0&&il2_class_name(m,yk)=="LG_PickupItem_Sync")kPickupSync=yk;
 if(yk!=kPickupSync)return -1;
 uint64 io=class_offset(m,kPickupSync,"item");if(io==0)return -1;
 uint64 item=m.q(sync+io);uint64 ik=il2_class_of(m,item);if(!pointer(ik))return -1;
 ItemInfo e;e.item=item;e.state_at=sup+co;e.kind=item_kind(il2_class_name(m,ik));
 std::string n="";uint64 no=class_offset(m,ik,"<PublicName>k__BackingField");
 if(no!=0)n=managed_string(m,m.q(item+no),64);
 if(e.kind==ITEM_ARTIFACT){
  n="Artifact";uint64 ao=class_offset(m,ik,"m_artifactCategory");
  if(ao!=0){int64 c=sx32(m.d(item+ao));if(c==0)n="Muted Artifact";if(c==1)n="Bold Artifact";if(c==2)n="Aggressive Artifact";}
 }
 if(e.kind==ITEM_PACK){uint64 ao=class_offset(m,ik,"pItemData");if(ao!=0)e.ammo_at=item+ao;}
 if(e.kind==ITEM_KEY){
  uint64 ko=class_offset(m,ik,"m_keyItem");uint64 key=ko!=0?m.q(item+ko):0;uint64 kk=il2_class_of(m,key);
  if(pointer(kk)){
   uint64 a=class_offset(m,kk,"m_keyName"),b=class_offset(m,kk,"m_keyNum");std::string kn="";if(a!=0)kn=managed_string(m,m.q(key+a),48);
   if(!kn.empty()){n=kn;if(b!=0)n+="_"+std::to_string(sx32(m.d(key+b)));}
  }
 }
 bool plain=true;for(uint64 c=0;c<n.size();c+=1)if(static_cast<uint8>(n[c])>=128)plain=false;
 if(!plain){uint64 nat=m.q(item+NATIVE_PTR);uint64 go=pointer(nat)?m.q(nat+COMPONENT_GAMEOBJECT):0;std::string gn="";if(pointer(go))gn=m.cstr(m.q(go+GAMEOBJECT_NAME),96);
  uint64 cl=gn.find("(Clone)");if(cl!=std::string::npos)gn=gn.substr(0,cl);cl=gn.find("_Pickup");if(cl!=std::string::npos)gn=gn.substr(0,cl)+gn.substr(cl+7);if(gn.find("Consumable_")==0)gn=gn.substr(11);n=gn;}
 if(n.empty())n="Item";
 e.name=n;e.tr=component_transform(m,item);
 uint64 xo=class_offset(m,ik,"<PickupInteraction>k__BackingField");uint64 act=xo!=0?m.q(item+xo):0;uint64 ak=il2_class_of(m,act);
 if(pointer(ak)){
  uint64 co=class_offset(m,ak,"m_colliderToOwn");uint64 col=co!=0?m.q(act+co):0;uint64 ck=il2_class_of(m,col);
  uint64 cn=pointer(ck)?m.q(col+NATIVE_PTR):0;std::vector<uint8> cb;
  if(pointer(cn)&&il2_class_name(m,ck)=="BoxCollider"&&m.read(cn+BOXCOLLIDER_CENTER,24,cb)){
   e.bcx=f32_at(cb,0,0);e.bcy=f32_at(cb,4,0);e.bcz=f32_at(cb,8,0);e.bsx=f32_at(cb,12,0);e.bsy=f32_at(cb,16,0);e.bsz=f32_at(cb,20,0);
   bool sane=e.bsx>0.01&&e.bsx<4&&e.bsy>0.01&&e.bsy<4&&e.bsz>0.01&&e.bsz<4&&e.bcx>-3&&e.bcx<3&&e.bcy>-3&&e.bcy<3&&e.bcz>-3&&e.bcz<3;
   if(sane)e.box_tr=component_transform(m,col);
  }
 }
 item_infos.push_back(e);if(pointer(act))act_item[act]=static_cast<int64>(item_infos.size())-1;
 return static_cast<int64>(item_infos.size())-1;
}
uint64 replicator_state(Mem& m,uint64 sync){
 uint64 sk=il2_class_of(m,sync);if(!pointer(sk))return 0;uint64 ro=class_offset(m,sk,"m_stateReplicator");if(ro==0)return 0;
 uint64 r=m.q(sync+ro);uint64 rk=il2_class_of(m,r);if(!pointer(rk))return 0;uint64 co=class_offset(m,rk,"m_currentState");return co!=0?r+co:0;
}
int64 learn_box(Mem& m,uint64 c){
 uint64 ck=il2_class_of(m,c);if(!pointer(ck))return -1;
 uint64 co=class_offset(m,ck,"m_core");if(co==0)return -1;
 uint64 core=m.q(c+co);uint64 kk=il2_class_of(m,core);if(!pointer(kk))return -1;
 uint64 oo=class_offset(m,kk,"m_isOpen"),lo=class_offset(m,kk,"m_isLocker");if(oo==0)return -1;
 BoxInfo e;e.core=core;e.open_at=core+oo;e.locker=lo!=0&&m.u8(core+lo)==1;
 if(!transform_position(m,component_transform(m,c),e.x,e.y,e.z))return -1;
 uint64 so=class_offset(m,kk,"m_storageComp");uint64 st=so!=0?m.q(core+so):0;uint64 sk=il2_class_of(m,st);
 if(pointer(sk)){e.list_at=class_offset(m,sk,"m_pickupInteractions");if(e.list_at!=0)e.store=st;}
 uint64 io=class_offset(m,kk,"m_intOpen");if(io!=0)interact_corners(m,m.q(core+io),e.corner);
 uint64 wo=class_offset(m,kk,"m_weakLock");uint64 lock=wo!=0?m.q(core+wo):0;uint64 wk=il2_class_of(m,lock);
 if(pointer(wk)){uint64 to=class_offset(m,wk,"m_lockType");if(to!=0)e.lock_type=static_cast<int64>(m.d(lock+to)&255);e.lock_at=replicator_state(m,lock);}
 box_infos.push_back(e);return static_cast<int64>(box_infos.size())-1;
}
struct TermInfo {float64 x=0,y=0,z=0,yc=1,ys=0;int64 serial=0;uint64 pw_at=0,part_at=0,held_at=0,pass_at=0,obj_at=0,active_at=0;};
std::string terminal_note(Mem& m,const TermInfo& e){
 std::string o="";
 if(e.pw_at!=0&&m.u8(e.pw_at)==1){
  std::string pw="";if(e.pass_at!=0)pw=managed_string(m,m.q(e.pass_at),32);
  if(pw.empty())o+=" [Locked]";else o+=" [PW "+pw+"]";
 }
 if(e.part_at!=0&&m.u8(e.part_at)==1){
  std::string part="";if(e.held_at!=0)part=managed_string(m,m.q(e.held_at),32);
  if(part.empty())o+=" [Password part]";else o+=" [Part "+part+"]";
 }
 if((e.obj_at!=0&&m.u8(e.obj_at)==1)||(e.active_at!=0&&m.u8(e.active_at)==1))o+=" [Objective]";
 return o;
}
std::map<uint64,int64> term_seen;std::vector<TermInfo> term_infos;
uint64 kTermManager=0;
void collect_terminals(Mem& m,std::vector<Item>& out){
 if(kTermManager==0)kTermManager=il2_find_one("LevelGeneration","LG_ComputerTerminalManager");if(kTermManager==0)return;
 int64 cur=-1;bool st=false;if(!il2_field_offset(m,kTermManager,"Current",cur,st)||!st)return;
 uint64 mgr=read_static(m,kTermManager,cur);uint64 to=pointer(mgr)?class_offset(m,kTermManager,"m_terminals"):0;
 uint64 dict=to!=0?m.q(mgr+to):0;uint64 dk=il2_class_of(m,dict);if(!pointer(dk))return;
 uint64 eo=class_offset(m,dk,"entries"),co=class_offset(m,dk,"count");if(eo==0)eo=class_offset(m,dk,"_entries");if(co==0)co=class_offset(m,dk,"_count");if(eo==0||co==0)return;
 uint64 ca=m.q(dict+eo),cn=m.d(dict+co);std::vector<uint8> cb;if(cn==0||cn>400||!pointer(ca)||!m.read(ca+0x20,cn*0x18,cb))return;
 for(uint64 j=0;j<cn;j+=1){
  if(sx32(le(cb,j*0x18,4))<0)continue;
  uint64 c=le(cb,j*0x18+0x10,8);if(!pointer(c)||!pointer(m.q(c+NATIVE_PTR)))continue;
  int64 idx=-1;
  if(term_seen.contains(c))idx=term_seen[c];
  else{
   TermInfo e;uint64 tk=il2_class_of(m,c);uint64 so2=class_offset(m,tk,"m_serialNumber");if(so2!=0)e.serial=sx32(m.d(c+so2));
   uint64 o1=class_offset(m,tk,"<IsPasswordProtected>k__BackingField"),o2=class_offset(m,tk,"<HasPasswordPart>k__BackingField"),o3=class_offset(m,tk,"<HeldPasswordPart>k__BackingField");
   uint64 o4=class_offset(m,tk,"m_password"),o5=class_offset(m,tk,"m_isWardenObjective"),o6=class_offset(m,tk,"<IsActiveWardenObjectiveItem>k__BackingField"),o7=class_offset(m,tk,"m_CameraAlign");
   if(o1!=0)e.pw_at=c+o1;if(o2!=0)e.part_at=c+o2;if(o3!=0)e.held_at=c+o3;if(o4!=0)e.pass_at=c+o4;if(o5!=0)e.obj_at=c+o5;if(o6!=0)e.active_at=c+o6;
   if(transform_position(m,component_transform(m,c),e.x,e.y,e.z)){
    float64 ax=0,ay=0,az=0;
    if(o7!=0&&transform_position(m,component_transform(m,m.q(c+o7)),ax,ay,az)){
     float64 fx=ax-e.x,fz=az-e.z;float64 l=std::sqrt(fx*fx+fz*fz);if(l>0.1&&l<3.0){e.ys=fx/l;e.yc=fz/l;}
    }
    term_infos.push_back(e);idx=static_cast<int64>(term_infos.size())-1;
   }
   term_seen[c]=idx;
  }
  if(idx<0)continue;
  const TermInfo& e=term_infos[static_cast<uint64>(idx)];
  Item it;it.id=c;it.kind=ITEM_TERMINAL;it.x=e.x;it.y=e.y;it.z=e.z;it.name="TERMINAL_"+std::to_string(e.serial)+terminal_note(m,e);
  it.bw=0.45;it.bh=1.75;it.bz0=-0.35;it.bz1=0.3;it.yc=e.yc;it.ys=e.ys;out.push_back(it);
 }
}
struct DoorInfo {std::vector<float64> corner,scan_r;int64 zone_from=-1,zone_to=-1;uint64 state_at=0,stamp=0;float64 x=0,y=0,z=0;int64 serial=0;bool bulk=false;std::string key;std::vector<uint64> scan_state;std::vector<float64> scan_pos;};
int64 area_zone(Mem& m,uint64 area){
 uint64 ak=il2_class_of(m,area);if(!pointer(ak))return -1;uint64 zo=class_offset(m,ak,"m_zone");uint64 z=zo!=0?m.q(area+zo):0;uint64 zk=il2_class_of(m,z);if(!pointer(zk))return -1;
 uint64 no=class_offset(m,zk,"m_navInfo");uint64 nv=no!=0?m.q(z+no):0;uint64 nk=il2_class_of(m,nv);if(!pointer(nk))return -1;
 uint64 o=class_offset(m,nk,"Number");if(o==0)return -1;int64 n=sx32(m.d(nv+o));return n>=0&&n<100000?n:-1;
}
uint64 kBulkKey=0;
uint64 kSpitter=0;
void collect_spitters(Mem& m,std::vector<Item>& out){
 if(kSpitter==0)kSpitter=il2_find_one("","InfectionSpitter");if(kSpitter==0)return;
 uint64 at=il2_static_addr(m,kSpitter,"s_allSpitters");uint64 l=at!=0?m.q(at):0;if(!pointer(l))return;
 uint64 po=class_offset(m,kSpitter,"m_position");if(po==0)return;
 uint64 arr=m.q(l+0x10),n=m.d(l+0x18);std::vector<uint8> b;if(n==0||n>2000||!pointer(arr)||!m.read(arr+0x20,n*8,b))return;
 for(uint64 i=0;i<n;i+=1){
  uint64 c=le(b,i*8,8);if(!pointer(c)||!pointer(m.q(c+NATIVE_PTR)))continue;
  std::vector<uint8> p;if(!m.read(c+po,12,p))continue;
  Item it;it.id=c;it.kind=ITEM_SPITTER;it.x=f32_at(p,0,0);it.y=f32_at(p,4,0)-0.3;it.z=f32_at(p,8,0);
  if(it.x==0&&it.z==0)continue;
  it.name="Spitter";it.bw=0.3;it.bh=0.6;it.bz0=-0.3;it.bz1=0.3;out.push_back(it);
 }
}
void collect_bulkheads(Mem& m,std::vector<Item>& out){
 if(kBulkKey==0)kBulkKey=il2_find_one("","ProgressionObjective_BulkheadKey");if(kBulkKey==0)return;
 uint64 at=il2_static_addr(m,kBulkKey,"m_allBulkheadControllers");uint64 l=at!=0?m.q(at):0;if(!pointer(l))return;
 uint64 arr=m.q(l+0x10),n=m.d(l+0x18);std::vector<uint8> b;if(n==0||n>32||!pointer(arr)||!m.read(arr+0x20,n*8,b))return;
 for(uint64 i=0;i<n;i+=1){
  uint64 c=le(b,i*8,8);uint64 ck=il2_class_of(m,c);if(!pointer(ck)||!pointer(m.q(c+NATIVE_PTR)))continue;
  Item it;if(!transform_position(m,component_transform(m,c),it.x,it.y,it.z))continue;
  uint64 so=class_offset(m,ck,"m_serialNumber");it.id=c;it.kind=ITEM_BULKHEAD;it.y+=1.2;
  uint64 uo=class_offset(m,ck,"m_intUseKeyItem");if(uo!=0)interact_corners(m,m.q(c+uo),it.corner);
  it.name="BULKHEAD_DC";if(so!=0)it.name+="_"+std::to_string(sx32(m.d(c+so)));
  out.push_back(it);
 }
}
std::map<uint64,int64> door_seen;std::vector<DoorInfo> door_infos;uint64 oPortals=0;
void learn_scan(Mem& m,uint64 core,uint64 ck,DoorInfo& e){
 uint64 so=class_offset(m,ck,"m_sync"),po=class_offset(m,ck,"m_position");if(so==0||po==0)return;
 uint64 st=replicator_state(m,m.q(core+so));std::vector<uint8> b;if(st==0||!m.read(core+po,12,b))return;
 float64 r=0;uint64 so2=class_offset(m,ck,"m_playerScanner");uint64 sc=so2!=0?m.q(core+so2):0;uint64 sck=il2_class_of(m,sc);
 if(pointer(sck)){uint64 ro=class_offset(m,sck,"m_scanRadius");if(ro!=0)r=m.f(sc+ro,0);}if(!(r>0.3&&r<30.0))r=0;
 e.scan_r.push_back(r);e.scan_state.push_back(st);e.scan_pos.push_back(f32_at(b,0,0));e.scan_pos.push_back(f32_at(b,4,0));e.scan_pos.push_back(f32_at(b,8,0));
}
void learn_puzzle(Mem& m,uint64 pz,DoorInfo& e){
 uint64 zk=il2_class_of(m,pz);if(!pointer(zk))return;uint64 co=class_offset(m,zk,"m_chainedPuzzleCores");if(co==0)return;
 uint64 cores=m.q(pz+co);uint64 cn=pointer(cores)?m.q(cores+0x18):0;
 for(uint64 c=0;c<cn&&c<16;c+=1){
  uint64 core=m.q(cores+0x20+c*8);uint64 ck=il2_class_of(m,core);if(!pointer(ck))continue;
  uint64 ch=class_offset(m,ck,"m_childCores");
  if(ch==0){learn_scan(m,core,ck,e);continue;}
  uint64 kids=m.q(core+ch);uint64 kn=pointer(kids)?m.q(kids+0x18):0;
  for(uint64 j=0;j<kn&&j<16;j+=1){uint64 kid=m.q(kids+0x20+j*8);uint64 kk=il2_class_of(m,kid);if(pointer(kk))learn_scan(m,kid,kk,e);}
 }
}
int64 learn_door(Mem& m,uint64 door){
 uint64 dk=il2_class_of(m,door);if(!pointer(dk)||il2_class_name(m,dk)!="LG_SecurityDoor")return -1;
 uint64 so=class_offset(m,dk,"m_sync"),no=class_offset(m,dk,"m_serialNumber"),lo=class_offset(m,dk,"m_locks");if(so==0||no==0)return -1;
 DoorInfo e;e.state_at=replicator_state(m,m.q(door+so));if(e.state_at==0)return -1;
 e.serial=sx32(m.d(door+no));if(!transform_position(m,component_transform(m,door),e.x,e.y,e.z))return -1;
 uint64 locks=lo!=0?m.q(door+lo):0;uint64 lk=il2_class_of(m,locks);
 if(pointer(lk)){
  uint64 ko=class_offset(m,lk,"m_gateKeyItemNeeded"),bo=class_offset(m,lk,"m_bulkheadDCNeeded"),po=class_offset(m,lk,"<ChainedPuzzleToSolve>k__BackingField");
  uint64 key=ko!=0?m.q(locks+ko):0;uint64 kk=il2_class_of(m,key);
  if(pointer(kk)){
   uint64 a=class_offset(m,kk,"m_keyName"),b=class_offset(m,kk,"m_keyNum");
   if(a!=0)e.key=managed_string(m,m.q(key+a),48);
   if(!e.key.empty()&&b!=0)e.key+="_"+std::to_string(sx32(m.d(key+b)));
  }
  e.bulk=bo!=0&&pointer(m.q(locks+bo));
  if(po!=0){uint64 pz=m.q(locks+po);if(pointer(pz))learn_puzzle(m,pz,e);}
 }
 box_corners(m,component_transform(m,door),0,1.8,0,4.0,3.6,0.4,e.corner);
 uint64 go=class_offset(m,dk,"<Gate>k__BackingField");uint64 gt=go!=0?m.q(door+go):0;uint64 gk=il2_class_of(m,gt);
 if(pointer(gk)){uint64 a=class_offset(m,gk,"m_linksFrom"),b=class_offset(m,gk,"m_linksTo");if(a!=0)e.zone_from=area_zone(m,m.q(gt+a));if(b!=0)e.zone_to=area_zone(m,m.q(gt+b));}
 door_infos.push_back(e);return static_cast<int64>(door_infos.size())-1;
}
std::string door_note(int64 st,const DoorInfo& e){
 if(st==3){if(!e.key.empty())return " ["+e.key+"]";return " [Key]";}
 if(st==4)return " [Alarm scan]";if(st==5)return " [Scan]";if(st==6)return " [Generator]";if(st==7)return " [Locked]";
 if(st==8)return " [Scanning]";if(st==9)return " [Unlocked]";if(st==1)return "";
 if(e.bulk)return " [Bulkhead]";
 return "";
}
void collect_doors(Mem& m,uint64 node,std::vector<Item>& out){
 if(oPortals==0)oPortals=class_offset(m,kCourseNode,"m_portals");if(oPortals==0)return;
 uint64 pl=m.q(node+oPortals);if(!pointer(pl))return;
 uint64 pa=m.q(pl+0x10),pn=m.d(pl+0x18);std::vector<uint8> pb;if(pn==0||pn>64||!pointer(pa)||!m.read(pa+0x20,pn*8,pb))return;
 for(uint64 j=0;j<pn;j+=1){
  uint64 p=le(pb,j*8,8);uint64 pk=il2_class_of(m,p);if(!pointer(pk))continue;
  uint64 dof=class_offset(m,pk,"m_door");uint64 door=dof!=0?m.q(p+dof):0;if(!pointer(door))continue;
  int64 idx=-1;if(door_seen.contains(door))idx=door_seen[door];else{idx=learn_door(m,door);door_seen[door]=idx;}
  if(idx<0)continue;
  uint64 at=static_cast<uint64>(idx);if(door_infos[at].stamp==item_tick)continue;
  door_infos[at].stamp=item_tick;const DoorInfo& e=door_infos[at];
  int64 st=static_cast<int64>(m.d(e.state_at)&255);if(st==10)continue;
  Item it;it.id=door;it.kind=ITEM_DOOR;it.x=e.x;it.y=e.y+2.0;it.z=e.z;if(e.corner.size()==24)it.corner=e.corner;it.name="SEC_DOOR_"+std::to_string(e.serial);if(settings.item_zones&&e.zone_to>=0)it.name+=" > ZONE_"+std::to_string(e.zone_to);it.name+=door_note(st,e);out.push_back(it);
  for(uint64 c=0;c<e.scan_state.size();c+=1){
   uint64 ss=m.d(e.scan_state[c])&255;if(ss<1||ss>3)continue;
   Item sc;sc.id=e.scan_state[c];sc.kind=ITEM_SCAN;sc.x=e.scan_pos[c*3];sc.y=e.scan_pos[c*3+1]+0.3;sc.z=e.scan_pos[c*3+2];sc.name="Scan";
   if(c<e.scan_r.size()&&e.scan_r[c]>0){float64 r=e.scan_r[c];sc.y=e.scan_pos[c*3+1];sc.bw=r;sc.bz0=-r;sc.bz1=r;sc.bh=0.2;}out.push_back(sc);
  }
 }
}
void collect_items(Mem& m,std::vector<Item>& out,uint64& pickups,uint64& boxes){
 uint64 now=static_cast<uint64>(mono_us());
 if(now>=item_cache_until){slot_item.clear();item_infos.clear();act_item.clear();box_seen.clear();box_infos.clear();term_seen.clear();term_infos.clear();door_seen.clear();door_infos.clear();off_cache.clear();item_cache_until=now+20000000;}
 uint64 arr=read_static(m,kReplication,sSlots);uint64 n=pointer(arr)?m.q(arr+0x18):0;std::vector<uint8> ab;
 if(n>0&&n<=70000&&m.read(arr+0x20,n*8,ab)){
  for(uint64 i=0;i<n;i+=1){
   if(ab[i*8]==0&&ab[i*8+1]==0&&ab[i*8+2]==0&&ab[i*8+3]==0)continue;
   uint64 r=le(ab,i*8,8);if(!pointer(r))continue;
   int64 idx=-1;if(slot_item.contains(r))idx=slot_item[r];else{idx=learn_slot(m,r);slot_item[r]=idx;}
   if(idx<0)continue;
   const ItemInfo& e=item_infos[static_cast<uint64>(idx)];
   if(m.d(e.state_at)!=0||!pointer(m.q(e.item+NATIVE_PTR)))continue;
   Item it;if(!transform_position(m,e.tr,it.x,it.y,it.z)||(it.x==0&&it.y==0&&it.z==0))continue;
   pickups+=1;bool merged=false;std::string nm=e.name;
   if(e.ammo_at!=0){float64 am=m.f(e.ammo_at,0);if(am>=1.0&&am<=2000.0)nm+=" ("+std::to_string(static_cast<int64>((am+10.0)/20.0))+")";}
   for(uint64 j=0;j<out.size()&&!merged;j+=1){
    if(out[j].kind!=e.kind||out[j].name!=nm)continue;float64 dx=out[j].x-it.x,dy=out[j].y-it.y,dz=out[j].z-it.z;
    if(dx*dx+dy*dy+dz*dz<0.49){out[j].count+=1;merged=true;}
   }
   if(merged)continue;
   if(e.box_tr!=0){
    uint64 at=static_cast<uint64>(idx);float64 mx=item_infos[at].px-it.x,my=item_infos[at].py-it.y,mz=item_infos[at].pz-it.z;
    if(item_infos[at].corner.size()!=24||mx*mx+my*my+mz*mz>0.0001){item_corners(m,item_infos[at]);item_infos[at].px=it.x;item_infos[at].py=it.y;item_infos[at].pz=it.z;}
    if(item_infos[at].corner.size()==24)it.corner=item_infos[at].corner;
   }
   it.id=e.item;it.kind=e.kind;it.name=nm;out.push_back(it);
  }
 }
 collect_terminals(m,out);if(settings.item_bulkheads)collect_bulkheads(m,out);if(settings.item_spitters||(settings.map&&settings.map_spitters))collect_spitters(m,out);
 uint64 nodes=read_static(m,kCourseNode,sAllNodes);uint64 na=pointer(nodes)?m.q(nodes+0x10):0,nn=pointer(nodes)?m.d(nodes+0x18):0;
 std::vector<uint8> nb;if(nn==0||nn>5000||!pointer(na)||!m.read(na+0x20,nn*8,nb))return;
 for(uint64 i=0;i<nn;i+=1){
  uint64 node=le(nb,i*8,8);if(pointer(node))collect_doors(m,node,out);
  uint64 md=pointer(node)?m.q(node+oNodeMeta):0;uint64 mk=il2_class_of(m,md);if(!pointer(mk))continue;
  uint64 so=class_offset(m,mk,"StorageContainers");uint64 list=so!=0?m.q(md+so):0;if(!pointer(list))continue;
  uint64 ca=m.q(list+0x10),cn=m.d(list+0x18);std::vector<uint8> cb;if(cn==0||cn>500||!pointer(ca)||!m.read(ca+0x20,cn*8,cb))continue;
  for(uint64 j=0;j<cn;j+=1){
   uint64 c=le(cb,j*8,8);if(!pointer(c))continue;
   int64 idx=-1;if(box_seen.contains(c))idx=box_seen[c];else{idx=learn_box(m,c);box_seen[c]=idx;}
   if(idx<0)continue;
   const BoxInfo& e=box_infos[static_cast<uint64>(idx)];
   if(m.u8(e.open_at)!=0)continue;
   Item it;it.id=c;it.kind=ITEM_CONTAINER;it.x=e.x;it.y=e.y;it.z=e.z;if(e.corner.size()==24)it.corner=e.corner;
   if(e.locker)it.name="Locker";else it.name="Box";
   if(e.store!=0&&e.list_at!=0){
    uint64 l=m.q(e.store+e.list_at);uint64 ln=pointer(l)?m.d(l+0x18):0,la=pointer(l)?m.q(l+0x10):0;uint64 inside=0;std::string what="";std::vector<uint8> lb;
    if(ln>0&&ln<=32&&pointer(la)&&m.read(la+0x20,ln*8,lb)){
     for(uint64 q=0;q<ln;q+=1){
      uint64 a=le(lb,q*8,8);if(!act_item.contains(a))continue;uint64 ai=static_cast<uint64>(act_item[a]);if(ai>=item_infos.size())continue;
      if(m.d(item_infos[ai].state_at)!=0)continue;
      inside+=1;if(inside<=3){if(!what.empty())what+=", ";what+=item_infos[ai].name;}
     }
    }
    if(inside==0){if(settings.item_hide_empty)continue;it.name+=" [Empty]";}
    else if(settings.item_contents){it.name+=": "+what;if(inside>3)it.name+=" +"+std::to_string(inside-3);}
   }
   if(settings.item_locks&&e.lock_at!=0){uint64 ls=m.d(e.lock_at)&255;if(ls==0&&e.lock_type==1)it.name+=" [Melee lock]";if(ls==1&&e.lock_type==2)it.name+=" [Hack lock]";}
   out.push_back(it);boxes+=1;
  }
 }
}
void game_scan_items(Mem& m){
 if(!any_item_shown()){lock_guard g=lock_guard(gate);shared.items.clear();shared.pickups=0;shared.boxes=0;return;}
 item_tick+=1;if(item_tick%5!=1)return;
 uint64 begin=static_cast<uint64>(mono_us());
 if(!items_resolve(m))return;
 std::vector<Item> found;uint64 pickups=0,boxes=0;collect_items(m,found,pickups,boxes);
 lock_guard g=lock_guard(gate);
 shared.items=found;shared.pickups=pickups;shared.boxes=boxes;shared.item_us=static_cast<uint64>(mono_us())-begin;
}
void game_forget(){
 ga_base=0;ga_size=0;next_index_us=0;il2_forget();combat_forget();
 oDamageLimbs=0;limb_transform.clear();rig_seen.clear();rigs.clear();limb_weak.clear();limb_mul.clear();oLimbArmor=0;limb_armor_tried=false;oLimbType=0;oLimbMulti=0;oLimbGone=0;limb_fields_tried=false;oEnemyAI=0;oAIMode=0;oHibDetect=0;state_tried=false;term_seen.clear();term_infos.clear();kBulkKey=0;kSpitter=0;items_ready=false;kReplication=0;kPickupSync=0;kCourseNode=0;item_cache_until=0;item_tick=0;
 off_cache.clear();slot_item.clear();item_infos.clear();act_item.clear();box_seen.clear();box_infos.clear();
 kAgent=0;kPlayer=0;kEnemy=0;kPlayerManager=0;kCameraManager=0;kCameraController=0;
 kind_by_class.clear();dict_entries_at.clear();dict_count_at.clear();hp_at.clear();hp_max_at.clear();name_by_agent.clear();head_by_agent.clear();
}
Mem scan_mem;uint64 next_attach_us=0;bool resolved=false;
void forget_process(){
 scan_mem.close();resolved=false;game_forget();
 lock_guard g=lock_guard(gate);shared.pid=0;shared.view=0;shared.targets.clear();shared.items.clear();shared.pickups=0;shared.boxes=0;
}
bool attach(){
 proc_t p;try{p=ref_process(TARGET);}catch(...){return false;}
 if(!p.alive())return false;uint64 id=p.pid();if(id==0||!scan_mem.open(id))return false;
 lock_guard g=lock_guard(gate);shared.pid=id;return true;
}
uint64 kSettingsManager=0,window_tick=0;float64 gw_x=0,gw_y=0,gw_w=0,gw_h=0;
bool game_resolution(Mem& m,float64& w,float64& h){
 if(kSettingsManager==0)kSettingsManager=il2_find_one("","CellSettingsManager");if(kSettingsManager==0)return false;
 int64 so=-1;bool st=false;if(!il2_field_offset(m,kSettingsManager,"SettingsData",so,st)||!st)return false;
 uint64 data=read_static(m,kSettingsManager,so);uint64 dk=il2_class_of(m,data);if(!pointer(dk))return false;
 uint64 vo=class_offset(m,dk,"<Video>k__BackingField");uint64 video=vo!=0?m.q(data+vo):0;uint64 vk=il2_class_of(m,video);if(!pointer(vk))return false;
 uint64 ro=class_offset(m,vk,"Resolution");uint64 res=ro!=0?m.q(video+ro):0;uint64 rk=il2_class_of(m,res);if(!pointer(rk))return false;
 uint64 mo=class_offset(m,rk,"m_value");std::vector<uint8> b;if(mo==0||!m.read(res+mo,8,b))return false;
 w=f32_at(b,0,0);h=f32_at(b,4,0);return w>=320&&w<=16384&&h>=200&&h<=16384;
}
void game_window(Mem& m){
 window_tick+=1;if(window_tick%5!=1)return;
 float64 x=0,y=0,w=0,h=0;
 try{
  std::vector<window_info_t> ws=get_all_hwnds();
  for(uint64 i=0;i<ws.size();i+=1){
   if(ws[i].pid()!=m.pid)continue;vec2 z=get_window_size(ws[i].hwnd());if(z.x<200||z.y<150||z.x*z.y<=w*h)continue;
   vec2 p=get_window_pos(ws[i].hwnd());x=p.x;y=p.y;w=z.x;h=z.y;
  }
 }catch(...){w=0;}
 if(w>0){
  float64 rw=0,rh=0;
  if(game_resolution(m,rw,rh)){
   float64 dx=w-rw,dy=h-rh;
   if(dx>=0&&dx<=64&&dy>=0&&dy<=140){float64 side=dx*0.5,top=dy-side;if(top<0)top=dy*0.5;x+=side;y+=top;w=rw;h=rh;}
  }
 }
 gw_x=x;gw_y=y;gw_w=w;gw_h=h;
}
const uint64 PX_SHAPE=7,PX_STATIC=6,PX_DYNAMIC=5,PX_SHAPE_LAYER=0x50,GAMEOBJECT_COMPONENT_COUNT=0x40;
const uint64 OBJ_BOX=0,OBJ_BALL=1,OBJ_HULL=2,MAX_WORLD_TRIANGLES=4000000;
struct World {
 std::vector<float32> tri,node,onode;std::vector<uint64> link,olink,otype,oref;
 std::vector<float64> box,ball,hull,plane;uint64 meshes=0,ready=0;
};
Mem world_mem;uint64 px_scene=0,px_actors_at=0,px_sig=0,px_mask=0,px_check=0;bool px_built=false;
std::map<uint64,int64> px_class,px_restless;std::map<uint64,uint64> px_pose_sig,px_moved_at;
mutex world_gate;World world_shared;atomic_int64 world_version=atomic_int64(0);
World read_world(){lock_guard g=lock_guard(world_gate);return world_shared;}
mutex world_note_gate;std::string world_note_text="Off";
void world_say(bool ok,const std::string& s){lock_guard g=lock_guard(world_note_gate);world_note_text=s;}
std::string read_world_note(){lock_guard g=lock_guard(world_note_gate);return world_note_text;}
atomic_int64 px_hint=atomic_int64(0),world_mask=atomic_int64(0);uint64 kLayerManager=0,next_mask_us=0;
void world_inputs(Mem& m){
 uint64 now=static_cast<uint64>(mono_us());if(now<next_mask_us)return;next_mask_us=now+1000000;
 if(kLayerManager==0)kLayerManager=il2_find_one("","LayerManager");
 if(kLayerManager==0)return;
 uint64 at=il2_static_addr(m,kLayerManager,"MASK_WORLD");if(at!=0)world_mask.store(static_cast<int64>(m.d(at)));
}
void qrot(const std::vector<float64>& q,uint64 o,float64 x,float64 y,float64 z,float64& rx,float64& ry,float64& rz){
 float64 qx=q[o],qy=q[o+1],qz=q[o+2],qw=q[o+3];
 float64 tx=2.0*(qy*z-qz*y),ty=2.0*(qz*x-qx*z),tz=2.0*(qx*y-qy*x);
 rx=x+qw*tx+(qy*tz-qz*ty);ry=y+qw*ty+(qz*tx-qx*tz);rz=z+qw*tz+(qx*ty-qy*tx);
}
void qrot_back(const std::vector<float64>& q,uint64 o,float64 x,float64 y,float64 z,float64& rx,float64& ry,float64& rz){
 float64 qx=-q[o],qy=-q[o+1],qz=-q[o+2],qw=q[o+3];
 float64 tx=2.0*(qy*z-qz*y),ty=2.0*(qz*x-qx*z),tz=2.0*(qx*y-qy*x);
 rx=x+qw*tx+(qy*tz-qz*ty);ry=y+qw*ty+(qz*tx-qx*tz);rz=z+qw*tz+(qx*ty-qy*tx);
}
bool px_pose(const std::vector<uint8>& b,uint64 at,std::vector<float64>& T){
 T.resize(7);for(uint64 i=0;i<7;i+=1){float64 v=0;if(!f32(le(b,at+i*4,4),v))return false;T[i]=v;}
 float64 n=T[0]*T[0]+T[1]*T[1]+T[2]*T[2]+T[3]*T[3];if(n<0.9||n>1.1)return false;
 n=std::sqrt(n);for(uint64 i=0;i<4;i+=1)T[i]/=n;return true;
}
void px_mul(const std::vector<float64>& A,const std::vector<float64>& B,std::vector<float64>& C){
 float64 ax=A[0],ay=A[1],az=A[2],aw=A[3],bx=B[0],by=B[1],bz=B[2],bw=B[3];C.resize(7);
 C[0]=aw*bx+ax*bw+ay*bz-az*by;C[1]=aw*by-ax*bz+ay*bw+az*bx;C[2]=aw*bz+ax*by-ay*bx+az*bw;C[3]=aw*bw-ax*bx-ay*by-az*bz;
 float64 rx=0,ry=0,rz=0;qrot(A,0,B[4],B[5],B[6],rx,ry,rz);C[4]=A[4]+rx;C[5]=A[5]+ry;C[6]=A[6]+rz;
}
void px_point(const std::vector<float64>& T,float64 x,float64 y,float64 z,float64& rx,float64& ry,float64& rz){qrot(T,0,x,y,z,rx,ry,rz);rx+=T[4];ry+=T[5];rz+=T[6];}
bool px_find(Mem& m,uint64 comp){
 uint64 nat=pointer(comp)?m.q(comp+NATIVE_PTR):0;uint64 go=pointer(nat)?m.q(nat+COMPONENT_GAMEOBJECT):0;
 uint64 comps=pointer(go)?m.q(go+GAMEOBJECT_COMPONENTS):0,cc=pointer(go)?m.d(go+GAMEOBJECT_COMPONENT_COUNT):0;
 if(!pointer(comps)||cc==0||cc>32)return false;
 std::vector<uint8> b,sb,ab;
 for(uint64 k=0;k<cc;k+=1){
  uint64 nc=m.q(comps+k*16+8);if(!pointer(nc)||!m.read(nc,0x80,b))continue;
  for(uint64 o=0x18;o<0x80;o+=8){
   uint64 s=le(b,o,8);if(!pointer(s)||(m.d(s+8)&0xffff)!=PX_SHAPE||m.q(s+0x10)!=nc)continue;
   uint64 actor=m.q(s+0x28),scene=m.q(s+0x30);if(!pointer(actor)||!pointer(scene))continue;
   uint64 ct=m.d(actor+8)&0xffff;if(ct!=PX_STATIC&&ct!=PX_DYNAMIC)continue;
   if(!m.read(scene,0x6000,sb))continue;
   for(uint64 a=0;a+16<=sb.size();a+=8){
    uint64 p=le(sb,a,8),sz=le(sb,a+8,4),cap=le(sb,a+12,4)&0x7fffffff;
    if(!pointer(p)||sz==0||sz>400000||cap<sz)continue;
    if(!m.read(p,sz*8,ab))continue;
    for(uint64 i=0;i<sz;i+=1)if(le(ab,i*8,8)==actor){px_scene=scene;px_actors_at=a;px_sig=0;return true;}
   }
  }
 }
 return false;
}
int64 px_classify(Mem& m,const std::vector<uint8>& ab,uint64 mask){
 uint64 sp=le(ab,0x28,8),sc=le(ab,0x30,2);if(sc==0||sc>64||!pointer(sp))return 0;
 std::vector<uint8> lb,sb;if(sc>1&&!m.read(sp,sc*8,lb))return 0;
 for(uint64 k=0;k<sc;k+=1){
  uint64 s=sc==1?sp:le(lb,k*8,8);if(!pointer(s)||!m.read(s,0x9c,sb)||le(sb,8,2)!=PX_SHAPE)continue;
  uint64 fl=le(sb,0x90,1),L=le(sb,PX_SHAPE_LAYER,4);
  if((fl&2)!=0&&(fl&4)==0&&L<32&&((mask>>L)&1)!=0)return 1;
 }
 return 0;
}
bool px_statics(Mem& m,uint64 mask,std::vector<uint64>& out,uint64& sig){
 out.clear();sig=0;std::vector<uint8> h,ab,b;
 if(!m.read(px_scene+px_actors_at,16,h))return false;
 uint64 p=le(h,0,8),n=le(h,8,4);if(!pointer(p)||n==0||n>400000||!m.read(p,n*8,ab))return false;
 if(px_class.size()>300000||px_pose_sig.size()>300000){px_class.clear();px_pose_sig.clear();px_moved_at.clear();px_restless.clear();}
 px_check+=1;uint64 bad=0;
 for(uint64 i=0;i<n;i+=1){
  if((i&1023)==0&&loaded.load()==0)return false;
  uint64 a=le(ab,i*8,8);if(!pointer(a)||!m.read(a,0xb0,b)){bad+=1;continue;}
  uint64 ct=le(b,8,2);if(ct==PX_DYNAMIC)continue;if(ct!=PX_STATIC){bad+=1;continue;}
  int64 cls=0;if(px_class.contains(a))cls=px_class[a];else{cls=px_classify(m,b,mask);px_class[a]=cls;}
  if(cls==0||px_restless.contains(a))continue;
  uint64 ps=le(b,0x90,8)*7+le(b,0x98,8)*5+le(b,0xa0,8)*3+le(b,0xa8,4);
  if(px_pose_sig.contains(a)&&px_pose_sig[a]!=ps){
   if(px_moved_at.contains(a)&&px_moved_at[a]+1==px_check){px_restless[a]=1;px_pose_sig[a]=ps;continue;}
   px_moved_at[a]=px_check;
  }
  px_pose_sig[a]=ps;out.push_back(a);sig+=a*31+ps;
 }
 return bad*2<n;
}
void px_scaled(const std::vector<float64>& sc,bool plain,const std::vector<float64>& G,float64 x,float64 y,float64 z,float64& rx,float64& ry,float64& rz){
 if(!plain){float64 a=0,b=0,c=0;qrot(sc,3,x,y,z,a,b,c);qrot_back(sc,3,a*sc[0],b*sc[1],c*sc[2],x,y,z);}
 px_point(G,x,y,z,rx,ry,rz);
}
bool px_scale(const std::vector<uint8>& sb,std::vector<float64>& sc,bool& plain){
 sc.resize(7);for(uint64 i=0;i<3;i+=1)sc[i]=f32_at(sb,0x98+4+i*4,1);
 for(uint64 i=0;i<4;i+=1)sc[3+i]=f32_at(sb,0x98+16+i*4,i==3?1.0:0.0);
 float64 n=sc[3]*sc[3]+sc[4]*sc[4]+sc[5]*sc[5]+sc[6]*sc[6];if(n<0.9||n>1.1)return false;
 for(uint64 i=0;i<3;i+=1){float64 v=sc[i]<0?-sc[i]:sc[i];if(!(v>0.00001&&v<100000.0))return false;}
 plain=sc[0]>0.9999&&sc[0]<1.0001&&sc[1]>0.9999&&sc[1]<1.0001&&sc[2]>0.9999&&sc[2]<1.0001;return true;
}
bool px_mesh(Mem& m,const std::vector<uint8>& sb,const std::vector<float64>& G,World& w){
 uint64 mesh=le(sb,0x98+0x28,8);if(!pointer(mesh))return false;
 std::vector<uint8> h;if(!m.read(mesh,0x60,h))return false;uint64 ct=le(h,8,2);if(ct!=3&&ct!=4)return false;
 uint64 nv=le(h,0x20,4),nt=le(h,0x24,4),pv=le(h,0x28,8),pt=le(h,0x30,8);bool small=(le(h,0x5c,1)&2)!=0;
 if(nv==0||nt==0||nv>1000000||nt>2000000||!pointer(pv)||!addr_ok(pt)||w.tri.size()/9+nt>MAX_WORLD_TRIANGLES)return false;
 std::vector<uint8> vb,tb;if(!m.read(pv,nv*12,vb)||!m.read(pt,nt*(small?6:12),tb))return false;
 std::vector<float64> sc;bool plain=true;if(!px_scale(sb,sc,plain))return false;
 bool flip=sc[0]*sc[1]*sc[2]<0;
 std::vector<float32> v;v.resize(nv*3);
 for(uint64 i=0;i<nv;i+=1){
  float64 x=0,y=0,z=0;px_scaled(sc,plain,G,f32_at(vb,i*12,0),f32_at(vb,i*12+4,0),f32_at(vb,i*12+8,0),x,y,z);
  v[i*3]=x;v[i*3+1]=y;v[i*3+2]=z;
 }
 uint64 step=small?2:4;
 for(uint64 k=0;k<nt;k+=1){
  uint64 i0=le(tb,k*step*3,step),i1=le(tb,k*step*3+step,step),i2=le(tb,k*step*3+step*2,step);
  if(i0>=nv||i1>=nv||i2>=nv)continue;if(flip){uint64 x=i1;i1=i2;i2=x;}
  for(uint64 j=0;j<3;j+=1)w.tri.push_back(v[i0*3+j]);for(uint64 j=0;j<3;j+=1)w.tri.push_back(v[i1*3+j]);for(uint64 j=0;j<3;j+=1)w.tri.push_back(v[i2*3+j]);
 }
 w.meshes+=1;return true;
}
bool px_hull(Mem& m,const std::vector<uint8>& sb,const std::vector<float64>& G,World& w,std::vector<float32>& bb){
 uint64 mesh=le(sb,0x98+0x20,8);if(!pointer(mesh))return false;
 std::vector<uint8> h,pb;if(!m.read(mesh,0x50,h)||le(h,8,2)!=2)return false;
 uint64 np=le(h,0x47,1),polys=le(h,0x48,8);if(np<4||!pointer(polys)||!m.read(polys,np*20,pb))return false;
 std::vector<float64> sc;bool plain=true;if(!px_scale(sb,sc,plain))return false;
 uint64 first=w.plane.size()/4;
 for(uint64 i=0;i<np;i+=1){
  float64 nx=f32_at(pb,i*20,0),ny=f32_at(pb,i*20+4,0),nz=f32_at(pb,i*20+8,0),d=f32_at(pb,i*20+12,0),l=nx*nx+ny*ny+nz*nz;
  if(l<0.8||l>1.25){w.plane.resize(first*4);return false;}
  w.plane.push_back(nx);w.plane.push_back(ny);w.plane.push_back(nz);w.plane.push_back(d);
 }
 float64 cx=f32_at(h,0x20,0),cy=f32_at(h,0x24,0),cz=f32_at(h,0x28,0),ex=f32_at(h,0x2c,0),ey=f32_at(h,0x30,0),ez=f32_at(h,0x34,0);
 float64 lo[3]={1e30,1e30,1e30},hi[3]={-1e30,-1e30,-1e30};
 for(uint64 n=0;n<8;n+=1){
  float64 p[3]={0,0,0};px_scaled(sc,plain,G,cx+((n&1)!=0?ex:-ex),cy+((n&2)!=0?ey:-ey),cz+((n&4)!=0?ez:-ez),p[0],p[1],p[2]);
  for(uint64 a=0;a<3;a+=1){if(p[a]<lo[a])lo[a]=p[a];if(p[a]>hi[a])hi[a]=p[a];}
 }
 for(uint64 a=0;a<3;a+=1)bb.push_back(lo[a]-0.01);for(uint64 a=0;a<3;a+=1)bb.push_back(hi[a]+0.01);
 for(uint64 i=0;i<7;i+=1)w.hull.push_back(G[i]);for(uint64 i=0;i<7;i+=1)w.hull.push_back(sc[i]);
 w.hull.push_back(static_cast<float64>(first));w.hull.push_back(static_cast<float64>(np));
 return true;
}
void bvh_build(const std::vector<float32>& bb,std::vector<float32>& node,std::vector<uint64>& link,std::vector<uint64>& order){
 uint64 n=bb.size()/6;node.clear();link.clear();order.clear();if(n==0)return;
 order.resize(n);for(uint64 i=0;i<n;i+=1)order[i]=i;
 node.resize(n*12);link.resize(n*4);uint64 used=1;
 std::vector<uint64> st;st.resize(192);uint64 sp=3;st[0]=0;st[1]=0;st[2]=n;
 while(sp>0){
  sp-=3;uint64 nd=st[sp],s=st[sp+1],e=st[sp+2];
  float64 lo[3]={1e30,1e30,1e30},hi[3]={-1e30,-1e30,-1e30},clo[3]={1e30,1e30,1e30},chi[3]={-1e30,-1e30,-1e30};
  for(uint64 k=s;k<e;k+=1){
   uint64 t=order[k]*6;
   for(uint64 a=0;a<3;a+=1){
    float64 l=bb[t+a],h=bb[t+3+a],c=(l+h)*0.5;
    if(l<lo[a])lo[a]=l;if(h>hi[a])hi[a]=h;if(c<clo[a])clo[a]=c;if(c>chi[a])chi[a]=c;
   }
  }
  for(uint64 a=0;a<3;a+=1){node[nd*6+a]=lo[a];node[nd*6+3+a]=hi[a];}
  if(e-s<=4){link[nd*2]=s;link[nd*2+1]=e-s;continue;}
  uint64 ax=0;if(chi[1]-clo[1]>chi[ax]-clo[ax])ax=1;if(chi[2]-clo[2]>chi[ax]-clo[ax])ax=2;
  float64 mid=(clo[ax]+chi[ax])*0.5;uint64 i=s,j=e;
  while(i<j){uint64 t=order[i]*6;if((bb[t+ax]+bb[t+3+ax])*0.5<mid)i+=1;else{j-=1;uint64 x=order[i];order[i]=order[j];order[j]=x;}}
  if(i==s||i==e)i=(s+e)/2;
  uint64 L=used;used+=2;link[nd*2]=L;link[nd*2+1]=0;
  if(sp+6>st.size())st.resize(st.size()*2);
  st[sp]=L;st[sp+1]=s;st[sp+2]=i;st[sp+3]=L+1;st[sp+4]=i;st[sp+5]=e;sp+=6;
 }
 node.resize(used*6);link.resize(used*2);
}
void world_build(Mem& m,const std::vector<uint64>& statics,uint64 mask,World& w){
 std::vector<uint8> ab,sb,lb;std::vector<float64> T,L,G;std::vector<float32> obb;std::vector<uint64> ot,orf;
 for(uint64 i=0;i<statics.size();i+=1){
  if((i&255)==0&&loaded.load()==0)return;
  if(!m.read(statics[i],0xb0,ab)||!px_pose(ab,0x90,T))continue;
  uint64 sp=le(ab,0x28,8),sc=le(ab,0x30,2);if(sc==0||sc>64||!pointer(sp))continue;
  if(sc>1&&!m.read(sp,sc*8,lb))continue;
  for(uint64 k=0;k<sc;k+=1){
   uint64 s=sc==1?sp:le(lb,k*8,8);if(!pointer(s)||!m.read(s,0xc8,sb)||le(sb,8,2)!=PX_SHAPE)continue;
   uint64 fl=le(sb,0x90,1),layer=le(sb,PX_SHAPE_LAYER,4);if((fl&2)==0||(fl&4)!=0||layer>=32||((mask>>layer)&1)==0)continue;
   if(!px_pose(sb,0x70,L))continue;px_mul(T,L,G);
   uint64 type=le(sb,0x98,4);float64 r=f32_at(sb,0x9c,0),hh=f32_at(sb,0xa0,0),hz=f32_at(sb,0xa4,0);
   if(type==0||type==2){
    if(!(r>0&&r<10000))continue;if(type==0)hh=0;if(!(hh>=0&&hh<10000))continue;
    float64 ax=0,ay=0,az=0,bx=0,by=0,bz=0;px_point(G,-hh,0,0,ax,ay,az);px_point(G,hh,0,0,bx,by,bz);
    ot.push_back(OBJ_BALL);orf.push_back(w.ball.size());
    w.ball.push_back(ax);w.ball.push_back(ay);w.ball.push_back(az);w.ball.push_back(bx);w.ball.push_back(by);w.ball.push_back(bz);w.ball.push_back(r);
    obb.push_back((ax<bx?ax:bx)-r);obb.push_back((ay<by?ay:by)-r);obb.push_back((az<bz?az:bz)-r);
    obb.push_back((ax<bx?bx:ax)+r);obb.push_back((ay<by?by:ay)+r);obb.push_back((az<bz?bz:az)+r);
   }
   else if(type==3){
    if(!(r>=0&&r<10000&&hh>=0&&hh<10000&&hz>=0&&hz<10000))continue;
    ot.push_back(OBJ_BOX);orf.push_back(w.box.size());
    float64 he[3]={r,hh,hz},ex[3]={0.01,0.01,0.01};
    w.box.push_back(G[4]);w.box.push_back(G[5]);w.box.push_back(G[6]);
    for(uint64 a=0;a<3;a+=1){
     float64 x=0,y=0,z=0;qrot(G,0,a==0?1.0:0.0,a==1?1.0:0.0,a==2?1.0:0.0,x,y,z);w.box.push_back(x);w.box.push_back(y);w.box.push_back(z);
     ex[0]+=(x<0?-x:x)*he[a];ex[1]+=(y<0?-y:y)*he[a];ex[2]+=(z<0?-z:z)*he[a];
    }
    w.box.push_back(r);w.box.push_back(hh);w.box.push_back(hz);
    for(uint64 a=0;a<3;a+=1)obb.push_back(G[4+a]-ex[a]);for(uint64 a=0;a<3;a+=1)obb.push_back(G[4+a]+ex[a]);
   }
   else if(type==4){uint64 at=w.hull.size();if(px_hull(m,sb,G,w,obb)){ot.push_back(OBJ_HULL);orf.push_back(at);}}
   else if(type==5)px_mesh(m,sb,G,w);
  }
 }
 if(loaded.load()==0)return;
 std::vector<uint64> order;bvh_build(obb,w.onode,w.olink,order);
 w.otype.resize(order.size());w.oref.resize(order.size());
 for(uint64 k=0;k<order.size();k+=1){w.otype[k]=ot[order[k]];w.oref[k]=orf[order[k]];}
 uint64 n=w.tri.size()/9;std::vector<float32> tb;tb.resize(n*6);
 for(uint64 i=0;i<n;i+=1)for(uint64 a=0;a<3;a+=1){
  float32 p=w.tri[i*9+a],q=w.tri[i*9+3+a],r=w.tri[i*9+6+a];
  tb[i*6+a]=p<q?(p<r?p:r):(q<r?q:r);tb[i*6+3+a]=p>q?(p>r?p:r):(q>r?q:r);
 }
 if(loaded.load()==0)return;
 bvh_build(tb,w.node,w.link,order);
 std::vector<float32> t2;t2.resize(n*9);
 for(uint64 k=0;k<n;k+=1)for(uint64 j=0;j<9;j+=1)t2[k*9+j]=w.tri[order[k]*9+j];
 w.tri=t2;w.ready=1;
}
float64 unit_clamp(float64 v){return v<0?0:(v>1?1:v);}
float64 seg_dist2(float64 p1x,float64 p1y,float64 p1z,float64 q1x,float64 q1y,float64 q1z,float64 p2x,float64 p2y,float64 p2z,float64 q2x,float64 q2y,float64 q2z){
 float64 d1x=q1x-p1x,d1y=q1y-p1y,d1z=q1z-p1z,d2x=q2x-p2x,d2y=q2y-p2y,d2z=q2z-p2z,rx=p1x-p2x,ry=p1y-p2y,rz=p1z-p2z;
 float64 a=d1x*d1x+d1y*d1y+d1z*d1z,e=d2x*d2x+d2y*d2y+d2z*d2z,f=d2x*rx+d2y*ry+d2z*rz,s=0,t=0;
 if(a<=1e-12&&e<=1e-12){s=0;t=0;}
 else if(a<=1e-12){s=0;t=unit_clamp(f/e);}
 else{
  float64 c=d1x*rx+d1y*ry+d1z*rz;
  if(e<=1e-12){t=0;s=unit_clamp(-c/a);}
  else{
   float64 b=d1x*d2x+d1y*d2y+d1z*d2z,den=a*e-b*b;
   s=den>1e-12?unit_clamp((b*f-c*e)/den):0;t=(b*s+f)/e;
   if(t<0){t=0;s=unit_clamp(-c/a);}else if(t>1){t=1;s=unit_clamp((b-c)/a);}
  }
 }
 float64 x=p1x+d1x*s-p2x-d2x*t,y=p1y+d1y*s-p2y-d2y*t,z=p1z+d1z*s-p2z-d2z*t;
 return x*x+y*y+z*z;
}
bool object_blocks(const World& w,uint64 type,uint64 i,float64 ox,float64 oy,float64 oz,float64 dx,float64 dy,float64 dz,float64 len){
 if(type==OBJ_BOX){
  float64 rx=ox-w.box[i],ry=oy-w.box[i+1],rz=oz-w.box[i+2],t0=-1e30,t1=1e30;bool inside=true;
  for(uint64 a=0;a<3;a+=1){
   uint64 k=i+3+a*3;float64 h=w.box[i+12+a];
   float64 o=rx*w.box[k]+ry*w.box[k+1]+rz*w.box[k+2],d=dx*w.box[k]+dy*w.box[k+1]+dz*w.box[k+2];
   if(o<-h||o>h)inside=false;
   if(d>-1e-12&&d<1e-12){if(o<-h||o>h)return false;continue;}
   float64 ta=(-h-o)/d,tb=(h-o)/d;if(ta>tb){float64 x=ta;ta=tb;tb=x;}
   if(ta>t0)t0=ta;if(tb<t1)t1=tb;if(t0>t1)return false;
  }
  return !inside&&t0>=0&&t0<len;
 }
 if(type==OBJ_BALL){
  float64 r2=w.ball[i+6]*w.ball[i+6];
  if(seg_dist2(ox,oy,oz,ox,oy,oz,w.ball[i],w.ball[i+1],w.ball[i+2],w.ball[i+3],w.ball[i+4],w.ball[i+5])<=r2)return false;
  return seg_dist2(ox,oy,oz,ox+dx*len,oy+dy*len,oz+dz*len,w.ball[i],w.ball[i+1],w.ball[i+2],w.ball[i+3],w.ball[i+4],w.ball[i+5])<=r2;
 }
 float64 px=0,py=0,pz=0,qx=0,qy=0,qz=0,a=0,b=0,c=0;
 qrot_back(w.hull,i,ox-w.hull[i+4],oy-w.hull[i+5],oz-w.hull[i+6],px,py,pz);qrot_back(w.hull,i,dx,dy,dz,qx,qy,qz);
 qrot(w.hull,i+10,px,py,pz,a,b,c);qrot_back(w.hull,i+10,a/w.hull[i+7],b/w.hull[i+8],c/w.hull[i+9],px,py,pz);
 qrot(w.hull,i+10,qx,qy,qz,a,b,c);qrot_back(w.hull,i+10,a/w.hull[i+7],b/w.hull[i+8],c/w.hull[i+9],qx,qy,qz);
 uint64 first=static_cast<uint64>(w.hull[i+14])*4,count=static_cast<uint64>(w.hull[i+15]);float64 t0=-1e30,t1=1e30;bool inside=true;
 for(uint64 k=0;k<count;k+=1){
  uint64 p=first+k*4;float64 dist=w.plane[p]*px+w.plane[p+1]*py+w.plane[p+2]*pz+w.plane[p+3],den=w.plane[p]*qx+w.plane[p+1]*qy+w.plane[p+2]*qz;
  if(dist>0)inside=false;
  if(den>-1e-12&&den<1e-12){if(dist>0)return false;continue;}
  float64 t=-dist/den;
  if(den<0){if(t>t0)t0=t;}else if(t<t1)t1=t;
  if(t0>t1)return false;
 }
 return !inside&&t0>=0&&t0<len;
}
bool world_blocked(const World& w,float64 ox,float64 oy,float64 oz,float64 dx,float64 dy,float64 dz,float64 len){
 if(!(len>0))return false;
 float64 ix=1.0/(dx>-1e-12&&dx<1e-12?1e-12:dx),iy=1.0/(dy>-1e-12&&dy<1e-12?1e-12:dy),iz=1.0/(dz>-1e-12&&dz<1e-12?1e-12:dz);
 std::vector<uint64> st;st.resize(96);
 for(uint64 pass=0;pass<2;pass+=1){
  if(pass==0&&w.onode.size()<6)continue;if(pass==1&&w.node.size()<6)continue;
  uint64 sp=1;st[0]=0;
  while(sp>0){
   sp-=1;uint64 nd=st[sp],o=nd*6;float64 a1=0,a2=0,b1=0,b2=0,c1=0,c2=0;
   if(pass==0){a1=(w.onode[o]-ox)*ix;a2=(w.onode[o+3]-ox)*ix;b1=(w.onode[o+1]-oy)*iy;b2=(w.onode[o+4]-oy)*iy;c1=(w.onode[o+2]-oz)*iz;c2=(w.onode[o+5]-oz)*iz;}
   else{a1=(w.node[o]-ox)*ix;a2=(w.node[o+3]-ox)*ix;b1=(w.node[o+1]-oy)*iy;b2=(w.node[o+4]-oy)*iy;c1=(w.node[o+2]-oz)*iz;c2=(w.node[o+5]-oz)*iz;}
   float64 tmin=a1<a2?a1:a2,tmax=a1<a2?a2:a1;
   float64 lo=b1<b2?b1:b2,hi=b1<b2?b2:b1;if(lo>tmin)tmin=lo;if(hi<tmax)tmax=hi;
   lo=c1<c2?c1:c2;hi=c1<c2?c2:c1;if(lo>tmin)tmin=lo;if(hi<tmax)tmax=hi;
   if(tmax<0||tmin>tmax||tmin>len)continue;
   uint64 first=pass==0?w.olink[nd*2]:w.link[nd*2],count=pass==0?w.olink[nd*2+1]:w.link[nd*2+1];
   if(count==0){if(sp+2>st.size())st.resize(st.size()*2);st[sp]=first;st[sp+1]=first+1;sp+=2;continue;}
   if(pass==0){for(uint64 k=first;k<first+count;k+=1)if(object_blocks(w,w.otype[k],w.oref[k],ox,oy,oz,dx,dy,dz,len))return true;continue;}
   for(uint64 k=first;k<first+count;k+=1){
    uint64 t=k*9;float64 v0x=w.tri[t],v0y=w.tri[t+1],v0z=w.tri[t+2];
    float64 e1x=w.tri[t+3]-v0x,e1y=w.tri[t+4]-v0y,e1z=w.tri[t+5]-v0z,e2x=w.tri[t+6]-v0x,e2y=w.tri[t+7]-v0y,e2z=w.tri[t+8]-v0z;
    float64 px=dy*e2z-dz*e2y,py=dz*e2x-dx*e2z,pz=dx*e2y-dy*e2x,det=e1x*px+e1y*py+e1z*pz;
    if(det<=1e-12)continue;
    float64 sx=ox-v0x,sy=oy-v0y,sz=oz-v0z;float64 u=(sx*px+sy*py+sz*pz)/det;if(u<0||u>1)continue;
    float64 qx=sy*e1z-sz*e1y,qy=sz*e1x-sx*e1z,qz=sx*e1y-sy*e1x;float64 v=(dx*qx+dy*qy+dz*qz)/det;if(v<0||u+v>1)continue;
    float64 tt=(e2x*qx+e2y*qy+e2z*qz)/det;if(tt>0.0001&&tt<len)return true;
   }
  }
 }
 return false;
}
bool clear_ray(const World& w,float64 ox,float64 oy,float64 oz,float64 px,float64 py,float64 pz){
 float64 dx=px-ox,dy=py-oy,dz=pz-oz;float64 d=std::sqrt(dx*dx+dy*dy+dz*dz);if(d<0.4)return true;
 return !world_blocked(w,ox,oy,oz,dx/d,dy/d,dz/d,d-0.2);
}
std::string count_text(uint64 n){std::string s=std::to_string(n);std::string r="";for(uint64 i=0;i<s.size();i+=1){if(i>0&&(s.size()-i)%3==0)r+=",";r+=s.substr(i,1);}return r;}
void world_drop(){
 if(!px_built)return;px_built=false;px_sig=0;
 {lock_guard g=lock_guard(world_gate);world_shared=World();}
 world_version.store(world_version.load()+1);
}
std::map<uint64,int64> px_built_set;uint64 px_skipped=0;
uint64 px_mask_built=0,px_list_sum=0,px_full_due_us=0,px_built_us=0,px_builds=0;
void world_reset(){px_list_sum=0;px_full_due_us=0;px_scene=0;px_actors_at=0;px_sig=0;px_mask=0;px_class.clear();px_pose_sig.clear();px_moved_at.clear();px_restless.clear();}
uint64 world_tick(){
 uint64 pid=0;{lock_guard g=lock_guard(gate);pid=shared.pid;}
 if(!((settings.aim&&settings.aim_visible)||settings.hidden)||pid==0){world_drop();world_say(false,"Off");return 500000;}
 if(world_mem.pid!=pid){world_reset();world_drop();if(!world_mem.open(pid))return 500000;}
 uint64 mask=static_cast<uint64>(world_mask.load());
 if(mask==0){world_say(px_built,"Waiting for the game's layers");return 500000;}
 if(px_scene==0){
  uint64 hint=static_cast<uint64>(px_hint.load());
  if(hint==0||!px_find(world_mem,hint)){if(!px_built)world_say(false,"Looking for the level (an enemy must be in it)");return 1000000;}
 }
 if(mask!=px_mask){px_class.clear();px_mask=mask;}
 uint64 now=static_cast<uint64>(mono_us()),lsum=0;
 {
  std::vector<uint8> h,ab;
  if(world_mem.read(px_scene+px_actors_at,16,h)){
   uint64 p=le(h,0,8),n=le(h,8,4);
   if(pointer(p)&&n>0&&n<=400000&&world_mem.read(p,n*8,ab)){lsum=n*2654435761+1;for(uint64 i=0;i<n;i+=1)lsum+=le(ab,i*8,8)*31;}
  }
 }
 if(px_built&&lsum!=0&&lsum==px_list_sum&&mask==px_mask_built&&now<px_full_due_us)return 2000000;
 std::vector<uint64> st;uint64 sig=0;
 if(!px_statics(world_mem,mask,st,sig)){px_scene=0;return 1000000;}
 sig+=mask*2654435761;
 if(px_built&&sig==px_sig){px_list_sum=lsum;px_mask_built=mask;px_full_due_us=now+10000000;return 2000000;}
 if(px_built&&now<px_built_us+20000000)return 2000000;
 if(px_built&&mask==px_mask_built&&now<px_built_us+180000000){
  uint64 same=0;for(uint64 i=0;i<st.size();i+=1)if(px_built_set.contains(st[i]))same+=1;
  uint64 diff=(st.size()-same)+(px_built_set.size()-same);
  if(diff<200){px_skipped+=1;px_list_sum=lsum;px_full_due_us=now+10000000;return 2000000;}
 }
 if(!px_built)world_say(false,"Reading the level...");
 uint64 t0=static_cast<uint64>(mono_us());World w;world_build(world_mem,st,mask,w);uint64 us=static_cast<uint64>(mono_us())-t0;
 if(loaded.load()==0||w.ready==0)return 500000;
 px_built_set.clear();for(uint64 i=0;i<st.size();i+=1)px_built_set[st[i]]=1;
 px_sig=sig;px_built=true;px_list_sum=lsum;px_mask_built=mask;px_built_us=static_cast<uint64>(mono_us());px_full_due_us=px_built_us+10000000;px_builds+=1;
 std::string note=count_text(w.tri.size()/9)+" triangles in "+std::to_string(w.meshes)+" meshes, "+std::to_string(w.box.size()/15)+" boxes, "+std::to_string(w.hull.size()/16)+" hulls, "+std::to_string(w.ball.size()/7)+" round  |  built in "+std::to_string(us/1000)+" ms";
 {lock_guard g=lock_guard(world_gate);world_shared=w;}
 world_version.store(world_version.load()+1);
 if(px_builds>1)log_later("level read again ("+std::to_string(px_builds)+" times so far, "+std::to_string(px_skipped)+" small changes left for later): "+note);
 world_say(true,note);return 2000000;
}
mutex hidden_gate;std::map<uint64,int64> hidden_ids;bool hidden_any=false;
std::map<uint64,int64> read_hidden(){lock_guard g=lock_guard(hidden_gate);return hidden_ids;}
void hidden_pass(){
 std::map<uint64,int64> out;
 if(settings.hidden&&px_built&&world_shared.ready!=0){
  Shared s=read_shared();std::vector<float64> M,cam;
  if(s.pid!=0&&s.view!=0&&world_mem.pid==s.pid&&game_view(world_mem,s.view,M,cam)&&cam.size()==3){
   const World& w=world_shared;
   for(uint64 i=0;i<s.targets.size();i+=1){
    const Target& t=s.targets[i];if(t.kind!=KIND_ENEMY)continue;
    float64 x=0,y=0,z=0;if(!game_position(world_mem,t,x,y,z))continue;
    bool vis=clear_ray(w,cam[0],cam[1],cam[2],x,y+t.height*0.5,z);
    if(!vis&&t.has_head)vis=clear_ray(w,cam[0],cam[1],cam[2],x+t.hdx,y+t.hdy,z+t.hdz);
    if(!vis)vis=clear_ray(w,cam[0],cam[1],cam[2],x,y+t.height*0.9,z);
    for(uint64 k=0;!vis&&k*3+2<t.weak_off.size()&&k<4;k+=1)vis=clear_ray(w,cam[0],cam[1],cam[2],x+t.weak_off[k*3],y+t.weak_off[k*3+1],z+t.weak_off[k*3+2]);
    if(!vis)out[t.id]=1;
   }
  }
 }
 if(out.empty()&&!hidden_any)return;
 hidden_any=!out.empty();
 lock_guard g=lock_guard(hidden_gate);hidden_ids=out;
}
void world_callback(int64 data){
 if(loaded.load()==0)return;
 uint64 nap=500000;
 try{nap=world_tick();}catch(...){world_mem.close();world_reset();world_say(false,"Error reading the level; retrying");}
 for(uint64 i=0;i*50000<nap&&loaded.load()!=0;i+=1){
  if(i%2==0){try{hidden_pass();}catch(...){}}
  sleep_us(50000);
 }
}
const float64 DEG=57.29577951308232,RAD=0.017453292519943295;
const float64 AIM_SEED=0.05;
const int64 AIM_FIRST=12,AIM_MOST=300;
const uint64 AIM_SETTLE_US=22000,AIM_LAND_US=150000,AIM_TAKE_US=100000,AIM_FRAME_US=30000;
atomic_int64 aim_engaged=atomic_int64(0);
uint64 oRecoilSys=0,kRecoil=0,oRecVS=0,oRecRot=0,oRecOff=0,oRecForce=0;
uint64 kFPS=0,kLook=0,oYaw=0,oPitch=0,oMouseLook=0,oLookScale=0,oScaleFactor=0;
struct AimTarget {uint64 id=0,handle=0,hp_addr=0;int64 head_limb=-1;std::vector<uint64> shape_at;std::vector<int64> weak;std::vector<float64> weak_multi,mul;std::vector<uint64> limb_at;std::string name;};
atomic_int64 strike_charging=atomic_int64(0),strike_reach_cm=atomic_int64(0),strike_charge_pc=atomic_int64(-1);bool aim_melee=false;
struct AimLink {uint64 pid=0,fps=0,view=0;std::vector<AimTarget> targets;};
std::map<uint64,uint64> limb_shape_at;
std::vector<AimTarget> aim_found;
mutex aim_link_gate;AimLink aim_link;atomic_int64 aim_link_ver=atomic_int64(0);int64 aim_link_seq=0;
AimLink read_aim_link(){lock_guard g=lock_guard(aim_link_gate);return aim_link;}
void publish_aim_link(uint64 pid,uint64 fps,uint64 view){
 {lock_guard g=lock_guard(aim_link_gate);aim_link.pid=pid;aim_link.fps=fps;aim_link.view=view;aim_link.targets=aim_found;}
 aim_link_seq+=1;aim_link_ver.store(aim_link_seq);
}
void combat_resolve(Mem& m){
 if(kFPS==0)kFPS=il2_find_one("","FPSCamera");
 if(kLook==0)kLook=il2_find_one("","LookCameraController");
 if(kLook!=0&&oYaw==0){
  oYaw=class_offset(m,kLook,"m_yaw");oPitch=class_offset(m,kLook,"m_pitch");
  oLookScale=class_offset(m,kLook,"<ExtLookSpeedScale>k__BackingField");oScaleFactor=class_offset(m,kLook,"m_scaleFactor");
 }
 if(kFPS!=0&&oMouseLook==0)oMouseLook=class_offset(m,kFPS,"<MouseLookEnabled>k__BackingField");
 world_inputs(m);
}
void recoil_resolve(Mem& m,uint64 fps){
 if(shot_data_at.load()==0){uint64 kw=il2_find_one("","Weapon");uint64 at=kw!=0?il2_static_addr(m,kw,"s_weaponRayData"):0;if(at!=0)shot_data_at.store(static_cast<int64>(at));}
 if(fps==0||kFPS==0)return;
 if(oRecoilSys==0)oRecoilSys=class_offset(m,kFPS,"m_recoilSystem");
 if(oRecoilSys==0)return;
 uint64 rs=m.q(fps+oRecoilSys);uint64 k=pointer(rs)?il2_class_of(m,rs):0;if(!pointer(k)||k==kRecoil)return;
 kRecoil=k;oRecVS=class_offset(m,k,"CurrentVSPos");oRecRot=class_offset(m,k,"m_recoilRotateOffset");
 oRecOff=class_offset(m,k,"currentRecoilOffset");oRecForce=class_offset(m,k,"currentRecoilForce");
}
void combat_forget(){hack_other_k=0;hack_other_g=0;kFogVol=0;kHackTool=0;kHackGrid=0;oHackInv=0;oHackWield=0;oHackGame=0;hack_tried=false;kFocus=0;kPageMap=0;kMenuCam=0;map_focus_at.store(0);shot_data_at.store(0);oRecoilSys=0;kRecoil=0;oRecVS=0;oRecRot=0;oRecOff=0;oRecForce=0;kFPS=0;kLook=0;oYaw=0;oPitch=0;oMouseLook=0;oLookScale=0;oScaleFactor=0;limb_shape_at.clear();aim_found.clear();kLayerManager=0;next_mask_us=0;px_hint.store(0);world_mask.store(0);}
uint64 aim_camera_source(Mem& m){
 uint64 cm=read_static(m,kCameraManager,sCameraManager);uint64 cc=pointer(cm)?m.q(cm+oCurrentCam):0;
 if(!pointer(cc)||kFPS==0)return 0;
 uint64 k=il2_class_of(m,cc);if(!pointer(k)||!il2_is(m,k,kFPS))return 0;
 return cc;
}
uint64 find_limb_shape(Mem& m,uint64 L){
 if(limb_shape_at.contains(L))return limb_shape_at[L];
 uint64 nat=m.q(L+NATIVE_PTR);uint64 go=pointer(nat)?m.q(nat+COMPONENT_GAMEOBJECT):0;
 uint64 comps=pointer(go)?m.q(go+GAMEOBJECT_COMPONENTS):0,cc=pointer(go)?m.d(go+GAMEOBJECT_COMPONENT_COUNT):0;
 if(!pointer(comps)||cc==0||cc>32)return 0;
 uint64 at=0;std::vector<uint8> b;
 for(uint64 k=0;k<cc&&at==0;k+=1){
  uint64 nc=m.q(comps+k*16+8);if(!pointer(nc)||!m.read(nc,0x80,b))continue;
  for(uint64 o=0x18;o<0x80&&at==0;o+=8){uint64 s=le(b,o,8);if(pointer(s)&&(m.d(s+8)&0xffff)==PX_SHAPE&&m.q(s+0x10)==nc)at=nc+o;}
 }
 if(limb_shape_at.size()>20000)limb_shape_at.clear();
 limb_shape_at[L]=at;return at;
}
void aim_collect(Mem& m,uint64 agent,uint64 dmg,uint64 head_limb,const std::string& name){
 if(oDamageLimbs==0||!pointer(dmg))return;
 uint64 arr=m.q(dmg+oDamageLimbs);if(!pointer(arr))return;
 uint64 n=m.d(arr+0x18);std::vector<uint8> lb;if(n==0||n>48||!m.read(arr+0x20,n*8,lb))return;
 AimTarget t;t.id=agent;t.handle=agent;t.name=name;
 {uint64 hk=il2_class_of(m,dmg);if(pointer(hk)&&hp_at.contains(hk)&&hp_at[hk]!=0)t.hp_addr=dmg+hp_at[hk];}
 for(uint64 i=0;i<n;i+=1){
  uint64 L=le(lb,i*8,8);if(!pointer(L)){t.shape_at.push_back(0);t.mul.push_back(1.0);t.limb_at.push_back(0);continue;}
  if(i==0)px_hint.store(static_cast<int64>(L));
  t.shape_at.push_back(find_limb_shape(m,L));t.mul.push_back(limb_multiplier(m,L));t.limb_at.push_back(L);if(L==head_limb)t.head_limb=static_cast<int64>(i);
  float64 wm=weak_multiplier(m,L);
  if(wm>0&&(oLimbGone==0||m.u8(L+oLimbGone)==0)){t.weak.push_back(static_cast<int64>(i));t.weak_multi.push_back(wm);}
 }
 aim_found.push_back(t);
}
struct AimStatus {
 std::string state="Off",target="";bool locked=false;
 float64 x=0,y=0,z=0,radius=0,error=0,sight=0,distance=0,per_yaw=0,per_pitch=0,multi=0;uint64 moves=0,rate=0,ticks=0,rate_since=0;
};
mutex aim_status_gate;AimStatus aim_status;
AimStatus read_aim_status(){lock_guard g=lock_guard(aim_status_gate);return aim_status;}
class Front {
public:
 std::vector<int64> windows;uint64 pid=0,windows_us=0,focus_us=0;bool focus=false;
 bool check(uint64 id,uint64 now){
  if(id!=pid||now>=windows_us){
   windows.clear();pid=id;windows_us=now+2000000;focus_us=0;
   std::vector<window_info_t> w=get_all_hwnds();
   for(uint64 i=0;i<w.size();i+=1)if(w[i].pid()==static_cast<int64>(id)&&w[i].hwnd()!=0)windows.push_back(w[i].hwnd());
  }
  if(now>=focus_us){focus=false;focus_us=now+20000;for(uint64 i=0;i<windows.size();i+=1)if(is_foreground_window(windows[i]))focus=true;}
  return focus;
 }
};
Mem aim_mem;Front aim_front;AimStatus aim_work;
std::vector<AimTarget> aim_targets;int64 aim_seen_ver=-1;uint64 aim_pid=0,aim_fps=0,aim_cam=0;
uint64 aim_lock=0,aim_last=0,aim_pick_us=0,aim_search_us=0,aim_drop_us=0,aim_react_us=0;std::string aim_lock_name="";
bool aim_key_was=false,aim_toggled=false;
World aim_world;int64 aim_world_ver=-1;bool aim_hidden=false;
struct Sight {uint64 us=0;int64 kind=0,limb=-1;};
std::map<uint64,Sight> aim_sights;
bool aim_pending=false,aim_wait=false,aim_moved=false;float64 aim_yaw0=0,aim_pitch0=0,aim_yaw1=0,aim_pitch1=0,aim_scale0=1;
int64 aim_sent_x=0,aim_sent_y=0;uint64 aim_sent_us=0,aim_still_us=0,aim_wait_us=0;std::vector<float64> aim_seen;
float64 aim_rest_x=0,aim_rest_y=0;
float64 aim_per_yaw=0,aim_per_pitch=0,aim_try_yaw=0,aim_try_pitch=0;int64 aim_cal_yaw=0,aim_cal_pitch=0;
const uint64 SILENT_GAP_US=40,SILENT_SPIN_US=1000;
uint64 silent_rs=0,silent_bits=0;bool silent_on=false;
bool silent_put(uint64 rs,float64 vx,float64 vy){
 if(!pointer(rs)||kRecoil==0||oRecVS==0||il2_class_of(aim_mem,rs)!=kRecoil)return false;
 silent_bits=(f32_bits(vx)&0xffffffff)|((f32_bits(vy)&0xffffffff)<<32);
 return aim_mem.put(rs+oRecVS,silent_bits,8);
}
void silent_again(){if(silent_on&&silent_rs!=0)aim_mem.put(silent_rs+oRecVS,silent_bits,8);}
void silent_stop(){
 if(!silent_on)return;
 silent_on=false;silent_put(silent_rs,0.5,0.5);silent_rs=0;
}
void aim_release(){silent_stop();aim_lock=0;aim_last=0;aim_search_us=0;aim_pending=false;aim_wait=false;aim_rest_x=0;aim_rest_y=0;aim_engaged.store(0);}
float64 absf(float64 v){return v<0?-v:v;}
float64 wrap180(float64 a){while(a>180)a-=360;while(a<-180)a+=360;return a;}
void view_angles(float64 x,float64 y,float64 z,float64& yaw,float64& pitch){yaw=std::atan2(x,z)*DEG;pitch=std::atan2(-y,std::sqrt(x*x+z*z))*DEG;}
struct AimView {float64 sight=0;float64 yaw=0,pitch=0,scale=1,ox=0,oy=0,oz=0,fx=0,fy=0,fz=1,vyaw=0,vpitch=0;bool locked=false;std::vector<float64> M;};
const float64 SIGHT_MOST_DEG=6.0;
void aim_sight_line(AimView& v){
 v.sight=0;if(oRecoilSys==0||oRecVS==0)return;
 uint64 rs=aim_mem.q(aim_fps+oRecoilSys);if(!pointer(rs))return;
 std::vector<uint8> b;if(!aim_mem.read(rs+oRecVS,8,b))return;
 float64 vx=f32_at(b,0,0.5),vy=f32_at(b,4,0.5);
 if(!(vx>0.0&&vx<1.0&&vy>0.0&&vy<1.0))return;
 if(vx==0.5&&vy==0.5)return;
 float64 ax=v.M[0],ay=v.M[4],az=v.M[8],bx=v.M[1],by=v.M[5],bz=v.M[9];
 float64 al=std::sqrt(ax*ax+ay*ay+az*az),bl=std::sqrt(bx*bx+by*by+bz*bz);if(al<0.000001||bl<0.000001)return;
 float64 tx=(vx-0.5)*2.0/al,ty=(vy-0.5)*2.0/bl;
 float64 off=std::atan(std::sqrt(tx*tx+ty*ty))*DEG;if(off>SIGHT_MOST_DEG)return;
 float64 nx=v.fx+ax/al*tx+bx/bl*ty,ny=v.fy+ay/al*tx+by/bl*ty,nz=v.fz+az/al*tx+bz/bl*ty;
 float64 nl=std::sqrt(nx*nx+ny*ny+nz*nz);if(nl<0.000001)return;
 v.fx=nx/nl;v.fy=ny/nl;v.fz=nz/nl;v.sight=off;
}
bool aim_view(AimView& v){
 std::vector<uint8> b;if(!aim_mem.read(aim_fps,0x120,b))return false;
 v.yaw=f32_at(b,oYaw,0);v.pitch=f32_at(b,oPitch,0);v.locked=oMouseLook==0||le(b,oMouseLook,1)!=0;
 float64 s=1.0;if(oLookScale!=0)s*=f32_at(b,oLookScale,1);if(oScaleFactor!=0)s*=f32_at(b,oScaleFactor,1);
 if(!(s>0.02&&s<20.0))s=1.0;
 v.scale=s;
 std::vector<float64> cam;if(!game_view(aim_mem,aim_cam,v.M,cam)||v.M.size()!=16||cam.size()!=3)return false;
 float64 l=std::sqrt(v.M[3]*v.M[3]+v.M[7]*v.M[7]+v.M[11]*v.M[11]);if(l<0.000001)return false;
 v.fx=v.M[3]/l;v.fy=v.M[7]/l;v.fz=v.M[11]/l;v.ox=cam[0];v.oy=cam[1];v.oz=cam[2];
 if(!settings.aim_silent&&!aim_melee)aim_sight_line(v);
 view_angles(v.fx,v.fy,v.fz,v.vyaw,v.vpitch);return true;
}
float64 aim_angle(const AimView& v,float64 x,float64 y,float64 z){
 float64 dx=x-v.ox,dy=y-v.oy,dz=z-v.oz;float64 d=std::sqrt(dx*dx+dy*dy+dz*dz);if(d<0.000001)return 0;
 float64 c=(v.fx*dx+v.fy*dy+v.fz*dz)/d;if(c>1)c=1;if(c<-1)c=-1;
 return std::acos(c)*DEG;
}
bool limb_collider(Mem& m,uint64 shape_at,float64& x,float64& y,float64& z,float64& r){
 if(shape_at==0)return false;
 uint64 sh=m.q(shape_at);std::vector<uint8> sb,ab;
 if(!pointer(sh)||!m.read(sh,0xa8,sb)||le(sb,8,2)!=PX_SHAPE)return false;
 uint64 actor=le(sb,0x28,8);if(!pointer(actor)||!m.read(actor,0xb0,ab))return false;
 uint64 ct=le(ab,8,2);if(ct!=PX_STATIC&&ct!=PX_DYNAMIC)return false;
 float64 qx=f32_at(ab,0x90,0),qy=f32_at(ab,0x94,0),qz=f32_at(ab,0x98,0),qw=f32_at(ab,0x9c,1);
 float64 n=qx*qx+qy*qy+qz*qz+qw*qw;if(n<0.9||n>1.1)return false;
 float64 px=f32_at(sb,0x80,0),py=f32_at(sb,0x84,0),pz=f32_at(sb,0x88,0);
 float64 tx=2.0*(qy*pz-qz*py),ty=2.0*(qz*px-qx*pz),tz=2.0*(qx*py-qy*px);
 x=f32_at(ab,0xa0,0)+px+qw*tx+(qy*tz-qz*ty);y=f32_at(ab,0xa4,0)+py+qw*ty+(qz*tx-qx*tz);z=f32_at(ab,0xa8,0)+pz+qw*tz+(qx*ty-qy*tx);
 r=f32_at(sb,0x9c,0.1);if(!(r>0.01&&r<3.0))r=0.1;
 return !(x==0&&y==0&&z==0);
}
float64 aim_spot_mul=1.0;
float64 aim_limb_mul(const AimTarget& t,int64 i){if(i>=0&&static_cast<uint64>(i)<t.mul.size())return t.mul[static_cast<uint64>(i)];return 1.0;}
std::map<uint64,int64> aim_cycle;
bool aim_limb_cycle(const AimTarget& t,const AimView& v,float64& x,float64& y,float64& z,float64& r){
 uint64 n=t.shape_at.size();if(n==0||t.limb_at.size()!=n||oLimbGone==0)return false;
 std::vector<float64> c;std::vector<uint8> ok;float64 sx=0,sy=0,sz=0;uint64 got=0;
 for(uint64 i=0;i<n;i+=1){
  float64 cx=0,cy=0,cz=0,cr=0;bool has=limb_collider(aim_mem,t.shape_at[i],cx,cy,cz,cr);
  c.push_back(cx);c.push_back(cy);c.push_back(cz);c.push_back(cr);ok.push_back(has?1:0);
  if(has){sx+=cx;sy+=cy;sz+=cz;got+=1;}
 }
 if(got==0)return false;
 sx/=static_cast<float64>(got);sy/=static_cast<float64>(got);sz/=static_cast<float64>(got);
 int64 body=-1;float64 bd=0;
 for(uint64 i=0;i<n;i+=1){
  if(ok[i]==0)continue;float64 d=(c[i*4]-sx)*(c[i*4]-sx)+(c[i*4+1]-sy)*(c[i*4+1]-sy)+(c[i*4+2]-sz)*(c[i*4+2]-sz);
  if(body<0||d<bd){body=static_cast<int64>(i);bd=d;}
 }
 int64 pick=-1;
 if(aim_cycle.contains(t.id)){
  int64 k=aim_cycle[t.id];
  if(k>=0&&static_cast<uint64>(k)<n&&ok[static_cast<uint64>(k)]!=0&&pointer(t.limb_at[static_cast<uint64>(k)])&&aim_mem.u8(t.limb_at[static_cast<uint64>(k)]+oLimbGone)==0)pick=k;
 }
 float64 thick=body>=0?c[static_cast<uint64>(body)*4+3]*0.75:0.0;
 for(uint64 pass=0;pass<2&&pick<0;pass+=1){
  float64 best_h=0,best_a=0;
  for(uint64 i=0;i<n;i+=1){
   if((c[i*4+3]>=thick)!=(pass==1))continue;
   if(ok[i]==0||!pointer(t.limb_at[i])||aim_mem.u8(t.limb_at[i]+oLimbGone)!=0)continue;
   float64 h=0;if(oLimbHealth!=0)h=aim_mem.f(t.limb_at[i]+oLimbHealth,0);
   float64 a=aim_angle(v,c[i*4],c[i*4+1],c[i*4+2]);
   if(pick<0||h<best_h-0.01||(h<best_h+0.01&&a<best_a)){pick=static_cast<int64>(i);best_h=h;best_a=a;}
  }
  if(aim_cycle.size()>512)aim_cycle.clear();
  if(pick>=0)aim_cycle[t.id]=pick;
 }
 if(pick<0)pick=body;
 uint64 p=static_cast<uint64>(pick)*4;x=c[p];y=c[p+1];z=c[p+2];r=c[p+3];aim_spot_mul=aim_limb_mul(t,pick);return true;
}
bool aim_spot(const AimTarget& t,int64 mode,const AimView& v,float64& x,float64& y,float64& z,float64& r){
 aim_spot_mul=1.0;
 if(mode==0){
  float64 top=0;for(uint64 k=0;k<t.weak_multi.size();k+=1)if(t.weak_multi[k]>top)top=t.weak_multi[k];
  for(uint64 pass=0;pass<2;pass+=1){
   bool got=false;float64 best=0;
   for(uint64 k=0;k<t.weak.size()&&k<t.weak_multi.size();k+=1){
    bool is_top=t.weak_multi[k]>=top-0.01;if((pass==0)!=is_top)continue;
    uint64 i=static_cast<uint64>(t.weak[k]);if(i>=t.shape_at.size())continue;
    float64 cx=0,cy=0,cz=0,cr=0;if(!limb_collider(aim_mem,t.shape_at[i],cx,cy,cz,cr))continue;
    float64 a=aim_angle(v,cx,cy,cz);if(!got||a<best){got=true;best=a;x=cx;y=cy;z=cz;r=cr;aim_spot_mul=t.weak_multi[k];}
   }
   if(got)return true;
  }
  if(t.weak.size()==0&&aim_limb_cycle(t,v,x,y,z,r))return true;
  if(t.head_limb>=0&&static_cast<uint64>(t.head_limb)<t.shape_at.size()&&limb_collider(aim_mem,t.shape_at[static_cast<uint64>(t.head_limb)],x,y,z,r)){aim_spot_mul=aim_limb_mul(t,t.head_limb);return true;}
 }
 std::vector<float64> c;std::vector<int64> ci;float64 sx=0,sy=0,sz=0;
 for(uint64 i=0;i<t.shape_at.size();i+=1){
  float64 cx=0,cy=0,cz=0,cr=0;if(!limb_collider(aim_mem,t.shape_at[i],cx,cy,cz,cr))continue;
  c.push_back(cx);c.push_back(cy);c.push_back(cz);c.push_back(cr);ci.push_back(static_cast<int64>(i));sx+=cx;sy+=cy;sz+=cz;
 }
 uint64 n=c.size()/4;if(n==0)return false;
 sx/=static_cast<float64>(n);sy/=static_cast<float64>(n);sz/=static_cast<float64>(n);
 int64 pick=-1;float64 best=0;
 for(uint64 i=0;i<n;i+=1){
  float64 d=0;
  if(mode==2)d=aim_angle(v,c[i*4],c[i*4+1],c[i*4+2]);
  else d=(c[i*4]-sx)*(c[i*4]-sx)+(c[i*4+1]-sy)*(c[i*4+1]-sy)+(c[i*4+2]-sz)*(c[i*4+2]-sz);
  if(pick<0||d<best){pick=static_cast<int64>(i);best=d;}
 }
 uint64 p=static_cast<uint64>(pick)*4;x=c[p];y=c[p+1];z=c[p+2];r=c[p+3];aim_spot_mul=aim_limb_mul(t,ci[static_cast<uint64>(pick)]);return true;
}
int64 aim_sight(const AimTarget& t,int64 mode,const AimView& v,uint64 now,float64& x,float64& y,float64& z,float64& r){
 if(!aim_spot(t,mode,v,x,y,z,r))return 0;
 if(!settings.aim_visible||aim_world.ready==0)return 1;
 Sight s;bool known=aim_sights.contains(t.id);if(known)s=aim_sights[t.id];
 if(!known||now>=s.us+30000){
  s.us=now;s.kind=3;s.limb=-1;
  if(clear_ray(aim_world,v.ox,v.oy,v.oz,x,y,z))s.kind=1;
  else if(settings.aim_exposed){
   float64 best=-1;
   for(uint64 i=0;i<t.shape_at.size();i+=1){
    float64 cx=0,cy=0,cz=0,cr=0;if(!limb_collider(aim_mem,t.shape_at[i],cx,cy,cz,cr))continue;
    float64 d2=(cx-x)*(cx-x)+(cy-y)*(cy-y)+(cz-z)*(cz-z);if(best>=0&&d2>=best)continue;
    if(clear_ray(aim_world,v.ox,v.oy,v.oz,cx,cy,cz)){best=d2;s.kind=2;s.limb=static_cast<int64>(i);}
   }
  }
  if(aim_sights.size()>256)aim_sights.clear();
  aim_sights[t.id]=s;
 }
 if(s.kind==1)return 1;
 if(s.kind==2&&s.limb>=0&&static_cast<uint64>(s.limb)<t.shape_at.size()&&limb_collider(aim_mem,t.shape_at[static_cast<uint64>(s.limb)],x,y,z,r)){aim_spot_mul=aim_limb_mul(t,s.limb);return 1;}
 return 2;
}
void aim_learn(float64& per,float64& cand,float64 got,int64 n,float64 s){
 if(per!=0||(n>-3&&n<3))return;
 float64 r=got/static_cast<float64>(n)/s;if(absf(r)<0.005||absf(r)>1.0)return;
 if(cand!=0){float64 q=r/cand;if(q>0.75&&q<1.33){per=(cand+r)*0.5;cand=0;return;}}
 cand=r;
}
int64 aim_millionths(float64 v){return static_cast<int64>(v*1000000.0+(v<0?-0.5:0.5));}
void aim_sync_cal(){
 if(settings.aim_cal_yaw!=aim_cal_yaw){aim_cal_yaw=settings.aim_cal_yaw;aim_per_yaw=static_cast<float64>(aim_cal_yaw)/1000000.0;aim_try_yaw=0;}
 if(settings.aim_cal_pitch!=aim_cal_pitch){aim_cal_pitch=settings.aim_cal_pitch;aim_per_pitch=static_cast<float64>(aim_cal_pitch)/1000000.0;aim_try_pitch=0;}
}
void aim_store_cal(){
 if(aim_per_yaw!=0&&aim_cal_yaw==0){aim_cal_yaw=aim_millionths(aim_per_yaw);settings.aim_cal_yaw=aim_cal_yaw;}
 if(aim_per_pitch!=0&&aim_cal_pitch==0){aim_cal_pitch=aim_millionths(aim_per_pitch);settings.aim_cal_pitch=aim_cal_pitch;}
}
bool aim_landed(uint64 now,const AimView& v){
 if(aim_pending){
  float64 gy=v.yaw-aim_yaw0,gp=v.pitch-aim_pitch0;
  if(aim_per_yaw==0||aim_per_pitch==0){
   if(v.yaw!=aim_yaw1||v.pitch!=aim_pitch1){aim_yaw1=v.yaw;aim_pitch1=v.pitch;aim_still_us=now;aim_moved=true;}
   bool rested=aim_moved&&now>=aim_still_us+AIM_SETTLE_US;
   if(!rested&&now<aim_sent_us+AIM_LAND_US)return false;
   if(rested){aim_learn(aim_per_yaw,aim_try_yaw,gy,aim_sent_x,aim_scale0);aim_learn(aim_per_pitch,aim_try_pitch,gp,aim_sent_y,aim_scale0);aim_store_cal();}
   aim_pending=false;return true;
  }
  float64 ey=static_cast<float64>(aim_sent_x)*aim_per_yaw*aim_scale0,ep=static_cast<float64>(aim_sent_y)*aim_per_pitch*aim_scale0;
  bool taken=(ey!=0&&absf(gy)>=absf(ey)*0.5)||(ep!=0&&absf(gp)>=absf(ep)*0.5);
  if(!taken&&now<aim_sent_us+AIM_TAKE_US)return false;
  aim_pending=false;aim_wait=true;aim_seen=v.M;aim_wait_us=now+AIM_FRAME_US;
 }
 if(aim_wait){
  bool newer=aim_seen.size()!=16;for(uint64 i=0;i<16&&!newer;i+=1)if(v.M[i]!=aim_seen[i])newer=true;
  if(!newer&&now<aim_wait_us)return false;
  aim_wait=false;
 }
 return true;
}
float64 aim_pick_mul=1.0;
int64 aim_choose(uint64 now,const AimView& v,float64& px,float64& py,float64& pz,float64& pr,std::string& state){
 int64 mode=settings.aim_part;float64 fov=settings.aim_silent?settings.aim_silent_fov:settings.aim_fov,reach=settings.aim_distance;
 if(aim_melee){mode=settings.melee_aim_part;fov=settings.melee_aim_fov;reach=static_cast<float64>(strike_reach_cm.load())/100.0+settings.melee_aim_extra;}int64 at=-1;
 if(aim_lock!=0&&(settings.aim_sticky||now<aim_pick_us)){
  for(uint64 i=0;i<aim_targets.size()&&at<0;i+=1)if(aim_targets[i].id==aim_lock)at=static_cast<int64>(i);
  if(at>=0&&aim_sight(aim_targets[static_cast<uint64>(at)],mode,v,now,px,py,pz,pr)!=1)at=-1;
  if(at>=0){
   float64 dx=px-v.ox,dy=py-v.oy,dz=pz-v.oz;
   if(std::sqrt(dx*dx+dy*dy+dz*dz)>reach||aim_angle(v,px,py,pz)>fov*2.0+5.0)at=-1;
  }
  if(at>=0){aim_pick_mul=aim_spot_mul;return at;}
 }
 if(aim_lock!=0){aim_lock=0;aim_rest_x=0;aim_rest_y=0;aim_search_us=0;aim_drop_us=now;}
 state="Searching";if(aim_hidden)state="No clear shot";
 if(now<aim_search_us)return -1;
 aim_search_us=now+25000;float64 best=0,best_d=0,best_m=0;std::vector<uint8> b;uint64 hidden=0;
 for(uint64 i=0;i<aim_targets.size();i+=1){
  const AimTarget& t=aim_targets[i];
  if(!aim_mem.read(t.handle+oPosition,12,b))continue;
  float64 rx=f32_at(b,0,0),ry=f32_at(b,4,0)+1.0,rz=f32_at(b,8,0);
  float64 dx=rx-v.ox,dy=ry-v.oy,dz=rz-v.oz;float64 rd=std::sqrt(dx*dx+dy*dy+dz*dz);
  if(rd>reach+10.0||(rd>4.0&&aim_angle(v,rx,ry,rz)>fov+25.0))continue;
  float64 ax=0,ay=0,az=0,ar=0;int64 spot=aim_sight(t,mode,v,now,ax,ay,az,ar);if(spot==0)continue;
  dx=ax-v.ox;dy=ay-v.oy;dz=az-v.oz;float64 d=std::sqrt(dx*dx+dy*dy+dz*dz);if(d>reach)continue;
  float64 ang=aim_angle(v,ax,ay,az);if(ang>fov)continue;
  if(spot==2){hidden+=1;continue;}
  bool better=at<0;
  float64 mu=aim_spot_mul;
  if(!better){
   if(settings.aim_priority==1)better=d<best_d;
   else if(settings.aim_priority==2)better=mu>best_m+0.01||(mu>best_m-0.01&&ang<best);
   else better=ang<best;
  }
  if(better){best=ang;best_d=d;best_m=mu;aim_pick_mul=mu;at=static_cast<int64>(i);px=ax;py=ay;pz=az;pr=ar;}
 }
 aim_hidden=at<0&&hidden>0;state="Searching";if(aim_hidden)state="No clear shot";
 if(at<0)return -1;
 uint64 pick=aim_targets[static_cast<uint64>(at)].id;
 if(aim_last!=0&&pick!=aim_last&&settings.aim_switch>0&&now<aim_drop_us+static_cast<uint64>(settings.aim_switch*1000.0)){state="Switching";return -1;}
 if(pick!=aim_last)aim_react_us=now+static_cast<uint64>(settings.aim_reaction*1000.0);
 aim_lock=pick;aim_last=pick;aim_pick_us=now+100000;
 return at;
}
float64 lead_my=0,lead_mp=0,lead_oy=0,lead_op=0,lead_py=0,lead_pp=0;bool lead_ok=false;
float64 silent_tx=0,silent_ty=0,silent_tz=0,silent_ox=0,silent_oy=0,silent_oz=0,silent_al=0,silent_bl=0,silent_yaw=0,silent_pitch=0;
atomic_int64 turn_us=atomic_int64(0),turn_y=atomic_int64(0),turn_p=atomic_int64(0),turn2_us=atomic_int64(0),turn2_y=atomic_int64(0),turn2_p=atomic_int64(0),turn_rx=atomic_int64(0),turn_ry=atomic_int64(0);
void turn_note(float64 dy,float64 dp){
 turn2_us.store(turn_us.load());turn2_y.store(turn_y.load());turn2_p.store(turn_p.load());
 turn_y.store(static_cast<int64>(dy*1000.0));turn_p.store(static_cast<int64>(dp*1000.0));turn_us.store(mono_us());
}
atomic_int64 silent_live_us=atomic_int64(0),silent_sx=atomic_int64(0),silent_sy=atomic_int64(0),silent_sz=atomic_int64(0),silent_led=atomic_int64(0);
bool lead_angles(uint64 rs,float64& yaw,float64& pitch){
 std::vector<uint8> a,b;if(!aim_mem.read(aim_fps+oYaw,8,a)||!aim_mem.read(rs+oRecOff,8,b))return false;
 yaw=f32_at(a,0,0)+f32_at(b,4,0);pitch=f32_at(a,4,0)+f32_at(b,0,0);return true;
}
void lead_sync(const AimView& v,float64 ey,float64 ep){
 bool still=ey==lead_py&&ep==lead_pp;lead_py=ey;lead_pp=ep;
 if(v.vyaw==lead_my&&v.vpitch==lead_mp)return;
 lead_my=v.vyaw;lead_mp=v.vpitch;
 float64 al=std::sqrt(v.M[0]*v.M[0]+v.M[4]*v.M[4]+v.M[8]*v.M[8]);if(al<0.000001){lead_ok=false;return;}
 float64 y=v.vyaw*RAD;float64 flat=(v.M[0]*std::cos(y)-v.M[8]*std::sin(y))/al;
 if(!(flat>0.9998)||v.vpitch>80.0||v.vpitch<-80.0||oPitch!=oYaw+4||oRecOff==0){lead_ok=false;return;}
 if(!still&&lead_ok)return;
 lead_oy=v.vyaw-ey;lead_op=v.vpitch-ep;lead_ok=true;
}
bool silent_point(float64 yaw,float64 pitch,float64& vx,float64& vy){
 float64 y=(yaw+lead_oy)*RAD,p=(pitch+lead_op)*RAD;
 float64 cy=std::cos(y),sy=std::sin(y),cp=std::cos(p),sp=std::sin(p);
 float64 fx=sy*cp,fy=0.0-sp,fz=cy*cp,rx=cy,rz=0.0-sy;
 float64 ux=fy*rz,uy=fz*rx-fx*rz,uz=0.0-fy*rx;
 float64 dx=silent_tx-silent_ox,dy=silent_ty-silent_oy,dz=silent_tz-silent_oz;
 float64 f=dx*fx+dy*fy+dz*fz;if(f<0.05)return false;
 vx=0.5+(dx*rx+dz*rz)/f*silent_al*0.5;vy=0.5+(dx*ux+dy*uy+dz*uz)/f*silent_bl*0.5;
 return vx>0.02&&vx<0.98&&vy>0.02&&vy<0.98;
}
void silent_lead(){
 if(!silent_on||silent_rs==0)return;
 if(lead_ok&&settings.aim_silent_lead){
  float64 yaw=0,pitch=0;
  if(lead_angles(silent_rs,yaw,pitch)){
   if(yaw!=silent_yaw||pitch!=silent_pitch){
    turn_note(yaw-silent_yaw,pitch-silent_pitch);
    silent_yaw=yaw;silent_pitch=pitch;float64 vx=0.5,vy=0.5;
    if(!silent_point(yaw,pitch,vx,vy)){vx=0.5;vy=0.5;}
    silent_bits=(f32_bits(vx)&0xffffffff)|((f32_bits(vy)&0xffffffff)<<32);
   }
  }
 }
 aim_mem.put(silent_rs+oRecVS,silent_bits,8);
}
std::string silent_tick(uint64 now,const AimView& v,AimStatus& st){
 aim_pending=false;aim_wait=false;aim_rest_x=0;aim_rest_y=0;
 float64 px=0,py=0,pz=0,pr=0;std::string why="Searching";
 int64 at=aim_choose(now,v,px,py,pz,pr,why);
 if(at<0){silent_stop();aim_engaged.store(0);st.target="";return why;}
 aim_lock_name=aim_targets[static_cast<uint64>(at)].name;st.target=aim_lock_name;
 float64 dx=px-v.ox,dy=py-v.oy,dz=pz-v.oz;
 st.locked=true;st.x=px;st.y=py;st.z=pz;st.radius=pr;st.distance=std::sqrt(dx*dx+dy*dy+dz*dz);st.sight=0;st.error=aim_angle(v,px,py,pz);st.multi=aim_pick_mul;
 if(now<aim_react_us){silent_stop();aim_engaged.store(0);return "Reacting";}
 float64 ax=v.M[0],ay=v.M[4],az=v.M[8],bx=v.M[1],by=v.M[5],bz=v.M[9];
 float64 al=std::sqrt(ax*ax+ay*ay+az*az),bl=std::sqrt(bx*bx+by*by+bz*bz);
 float64 f=dx*v.fx+dy*v.fy+dz*v.fz;
 if(al<0.000001||bl<0.000001||f<0.05){silent_stop();aim_engaged.store(0);return "Silent: the target is behind the view";}
 float64 vx=0.5+(dx*ax+dy*ay+dz*az)/al/f*al*0.5,vy=0.5+(dx*bx+dy*by+dz*bz)/bl/f*bl*0.5;
 uint64 rs=aim_mem.q(aim_fps+oRecoilSys);float64 ey=0,ep=0;bool angles=pointer(rs)&&oRecOff!=0&&oPitch==oYaw+4&&lead_angles(rs,ey,ep);
 if(angles)lead_sync(v,ey,ep);else lead_ok=false;
 silent_tx=px;silent_ty=py;silent_tz=pz;silent_ox=v.ox;silent_oy=v.oy;silent_oz=v.oz;silent_al=al;silent_bl=bl;silent_yaw=ey;silent_pitch=ep;
 bool led=lead_ok&&settings.aim_silent_lead;if(led)silent_point(ey,ep,vx,vy);
 if(!(vx>0.02&&vx<0.98&&vy>0.02&&vy<0.98)){silent_stop();aim_engaged.store(0);return "Silent: the target is off the screen";}
 if(silent_on&&rs!=silent_rs)silent_stop();
 if(!silent_put(rs,vx,vy)){silent_on=false;silent_rs=0;aim_engaged.store(0);return "Silent: the sight could not be written";}
 silent_sx.store(static_cast<int64>(px*1000.0));silent_sy.store(static_cast<int64>(py*1000.0));silent_sz.store(static_cast<int64>(pz*1000.0));silent_led.store(led?1:0);silent_live_us.store(static_cast<int64>(now));
 silent_on=true;silent_rs=rs;aim_engaged.store(0);st.moves+=1;
 return "Silent: shots go to the target";
}
std::string aim_tick(uint64 now,AimStatus& st){
 st.locked=false;st.per_yaw=aim_per_yaw;st.per_pitch=aim_per_pitch;
 aim_melee=settings.melee_aim&&strike_charging.load()==1;
 if(!settings.aim&&!aim_melee){aim_release();return "Off";}
 aim_sync_cal();
 int64 ver=aim_link_ver.load();
 if(ver!=aim_seen_ver){AimLink A=read_aim_link();aim_targets=A.targets;aim_pid=A.pid;aim_fps=A.fps;aim_cam=A.view;aim_seen_ver=ver;}
 if(aim_pid==0){aim_release();return "Waiting for the game";}
 if(settings.aim_visible){int64 wv=world_version.load();if(wv!=aim_world_ver){aim_world=read_world();aim_world_ver=wv;aim_sights.clear();}}
 else if(aim_world_ver!=-1){aim_world=World();aim_world_ver=-1;aim_sights.clear();aim_hidden=false;}
 if(aim_mem.pid!=aim_pid&&!aim_mem.open(aim_pid)){aim_release();return "Waiting for the game";}
 int64 key=settings.aim_key;if(!aim_melee&&(key<=0||key>255)){aim_release();aim_toggled=false;return "No aim key set";}
 bool down=key>0&&key<=255&&key_down(key);
 if(settings.aim_key_mode==1){
  if(down&&!aim_key_was)aim_toggled=!aim_toggled;
  aim_key_was=down;
  if(!aim_toggled&&!aim_melee){aim_release();return "Ready (toggled off)";}
 }
 else{aim_key_was=down;aim_toggled=false;if(!down&&!aim_melee){aim_release();return "Ready";}}
 AimView v;
 if(aim_fps==0||aim_cam==0||oYaw==0||oPitch==0||!aim_view(v)){aim_release();return "Waiting for your player";}
 if(!v.locked){aim_release();return "Paused: the game's cursor is free";}
 if(!aim_front.check(aim_pid,now)){aim_release();return "Paused: the game is not in front";}
 if(settings.aim_silent&&!aim_melee)return silent_tick(now,v,st);
 silent_stop();
 if((aim_pending||aim_wait)&&!aim_landed(now,v)){st.locked=aim_lock!=0;st.target=aim_lock_name;return "Locked";}
 float64 px=0,py=0,pz=0,pr=0;std::string why="Searching";
 int64 at=aim_choose(now,v,px,py,pz,pr,why);
 if(at<0){aim_engaged.store(0);st.target="";return why;}
 aim_lock_name=aim_targets[static_cast<uint64>(at)].name;st.target=aim_lock_name;
 float64 dx=px-v.ox,dy=py-v.oy,dz=pz-v.oz;
 st.locked=true;st.x=px;st.y=py;st.z=pz;st.radius=pr;st.distance=std::sqrt(dx*dx+dy*dy+dz*dz);st.multi=aim_pick_mul;
 float64 tyaw=0,tpitch=0;view_angles(dx,dy,dz,tyaw,tpitch);
 st.sight=v.sight;float64 dyaw=wrap180(tyaw-v.vyaw),dpitch=tpitch-v.vpitch;st.error=std::sqrt(dyaw*dyaw+dpitch*dpitch);
 if(now<aim_react_us){aim_engaged.store(0);return "Reacting";}
 aim_engaged.store(1);
 if(st.error<0.03)return "On target";
 float64 per_y=aim_per_yaw,per_p=aim_per_pitch;
 if(per_y==0)per_y=AIM_SEED;
 if(per_p==0)per_p=absf(per_y);
 float64 smooth=settings.aim_smooth<1?1.0:settings.aim_smooth;
 aim_rest_x+=dyaw/smooth/(per_y*v.scale);aim_rest_y+=dpitch/smooth/(per_p*v.scale);
 int64 mx=static_cast<int64>(aim_rest_x),my=static_cast<int64>(aim_rest_y);
 int64 cap_x=aim_per_yaw==0?AIM_FIRST:AIM_MOST,cap_y=aim_per_pitch==0?AIM_FIRST:AIM_MOST;
 if(mx>cap_x)mx=cap_x;if(mx<-cap_x)mx=-cap_x;if(my>cap_y)my=cap_y;if(my<-cap_y)my=-cap_y;
 aim_rest_x-=static_cast<float64>(mx);aim_rest_y-=static_cast<float64>(my);
 if(aim_rest_x>1||aim_rest_x<-1)aim_rest_x=0;
 if(aim_rest_y>1||aim_rest_y<-1)aim_rest_y=0;
 if(mx==0&&my==0)return "Locked";
 mouse_move_relative(mx,my);st.moves+=1;
 aim_pending=true;aim_moved=false;aim_sent_us=now;aim_sent_x=mx;aim_sent_y=my;aim_scale0=v.scale;
 aim_yaw0=v.yaw;aim_pitch0=v.pitch;aim_yaw1=v.yaw;aim_pitch1=v.pitch;
 return "Locked";
}
mutex log_gate;std::vector<std::string> log_queue;
void log_later(const std::string& what){lock_guard g=lock_guard(log_gate);if(log_queue.size()<40)log_queue.push_back(what);}
atomic_int64 beat_scan=atomic_int64(0),beat_paint=atomic_int64(0),beat_aim=atomic_int64(0),beat_rcs=atomic_int64(0),silent_busy=atomic_int64(0);
std::string ms_text(uint64 us){return std::to_string(us/1000)+" ms";}
std::string deg_text(float64 v){std::string o="";if(v<0){o="-";v=-v;}int64 t=static_cast<int64>(v*100.0+0.5);std::string f=std::to_string(t%100);if(f.size()<2)f="0"+f;return o+std::to_string(t/100)+"."+f;}
std::string ago_text(uint64 now,uint64 at){if(at==0)return "never";return ms_text(now>at?now-at:0)+" ago";}
std::string beat_text(uint64 now){
 uint64 s=static_cast<uint64>(beat_scan.load()),p=static_cast<uint64>(beat_paint.load()),a=static_cast<uint64>(beat_aim.load()),r=static_cast<uint64>(beat_rcs.load());
 std::string o="last ran: scan "+ago_text(now,s)+", overlay "+ago_text(now,p)+", aim "+ago_text(now,a)+", recoil "+ago_text(now,r);
 if(silent_busy.load()!=0)o+=" | silent aim writing";
 return o;
}
uint64 rcs_dbg_kicks=0,rcs_dbg_held=0,rcs_dbg_paused=0;float64 rcs_dbg_path_x=0,rcs_dbg_path_y=0,rcs_dbg_mx=0,rcs_dbg_my=0;
struct RcsStatus {std::string state="Off",missed_why="";float64 per_yaw=0,per_pitch=0,pulled_x=0,pulled_y=0;uint64 moves=0,ticks=0,rate=0,rate_since=0,missed=0,burst=0;};
mutex rcs_gate;RcsStatus rcs_status;
RcsStatus read_rcs_status(){lock_guard g=lock_guard(rcs_gate);return rcs_status;}
Mem rcs_mem;Front rcs_front;
uint64 rcs_pid=0,rcs_fps=0,rcs_sys=0;int64 rcs_seen_ver=-1;bool rcs_have=false;
float64 rcs_last_x=0,rcs_last_y=0,rcs_rest_x=0,rcs_rest_y=0,rcs_force=0,rcs_k=1.0;
float64 rcs_skip_x=0,rcs_skip_y=0;
uint64 rcs_kick_us=0,rcs_burst=0,rcs_shot_us=0,rcs_rng=88172645463325252;
float64 rcs_rnd(){rcs_rng=rcs_rng^(rcs_rng<<13);rcs_rng=rcs_rng^(rcs_rng>>7);rcs_rng=rcs_rng^(rcs_rng<<17);return static_cast<float64>(rcs_rng%1000000)/1000000.0;}
void rcs_idle(){rcs_have=false;rcs_rest_x=0;rcs_rest_y=0;rcs_skip_x=0;rcs_skip_y=0;}
float64 rcs_absorb(float64 d,float64& skip){
 if(skip==0||d==0||(d>0)==(skip>0))return d;
 float64 take=absf(d)<absf(skip)?absf(d):absf(skip);
 if(d>0){skip+=take;return d-take;}
 skip-=take;return d+take;
}
bool rcs_read(uint64 rs,float64& x,float64& y,float64& f){
 std::vector<uint8> a,b,c;
 if(!rcs_mem.read(rs+oRecRot,8,a)||!rcs_mem.read(rs+oRecOff,8,b)||!rcs_mem.read(rs+oRecForce,8,c))return false;
 float64 fx=f32_at(c,0,0),fy=f32_at(c,4,0);
 x=f32_at(a,0,0)+f32_at(b,0,0);y=f32_at(a,4,0)+f32_at(b,4,0);f=std::sqrt(fx*fx+fy*fy);return true;
}
std::string rcs_tick_core(uint64 now,RcsStatus& st){
 if(!settings.rcs){rcs_idle();return "Off";}
 int64 ver=aim_link_ver.load();
 if(ver!=rcs_seen_ver){AimLink A=read_aim_link();rcs_pid=A.pid;rcs_fps=A.fps;rcs_seen_ver=ver;}
 if(rcs_pid==0){rcs_idle();return "Waiting for the game";}
 if(rcs_fps==0||oRecoilSys==0||oRecRot==0||oRecOff==0||oRecForce==0||oYaw==0){rcs_idle();return "Waiting for your player";}
 if(rcs_mem.pid!=rcs_pid&&!rcs_mem.open(rcs_pid)){rcs_idle();return "Waiting for the game";}
 std::vector<uint8> b;if(!rcs_mem.read(rcs_fps,0x120,b)){rcs_idle();return "Waiting for your player";}
 bool locked=oMouseLook==0||le(b,oMouseLook,1)!=0;
 float64 s=1.0;if(oLookScale!=0)s*=f32_at(b,oLookScale,1);if(oScaleFactor!=0)s*=f32_at(b,oScaleFactor,1);
 if(!(s>0.02&&s<20.0))s=1.0;
 uint64 rs=rcs_mem.q(rcs_fps+oRecoilSys);if(!pointer(rs)){rcs_idle();return "Waiting for your player";}
 float64 x=0,y=0,f=0,x2=0,y2=0,f2=0;
 if(!rcs_read(rs,x,y,f)||!rcs_read(rs,x2,y2,f2)){rcs_idle();return "Waiting for your player";}
 if(x!=x2||y!=y2)return "Ready";
 if(rs!=rcs_sys||!rcs_have){rcs_sys=rs;rcs_have=true;rcs_last_x=x;rcs_last_y=y;rcs_rest_x=0;rcs_rest_y=0;rcs_skip_x=0;rcs_skip_y=0;rcs_force=f;rcs_burst=0;return "Ready";}
 float64 dx=x-rcs_last_x,dy=y-rcs_last_y;rcs_last_x=x;rcs_last_y=y;
 if(dx<10&&dx>-10&&dy<10&&dy>-10){rcs_dbg_path_x+=absf(dx);rcs_dbg_path_y+=absf(dy);}
 if(f>rcs_force+0.03){
  if(now>rcs_kick_us+400000)rcs_burst=0;
  rcs_burst+=1;rcs_dbg_kicks+=1;rcs_kick_us=now;rcs_k=1.0+settings.rcs_random*0.01*(rcs_rnd()*2.0-1.0);
 }
 else if(now>rcs_kick_us+400000)rcs_burst=0;
 rcs_force=f;st.burst=rcs_burst;
 float64 per_y=static_cast<float64>(settings.aim_cal_yaw)/1000000.0*s,per_p=static_cast<float64>(settings.aim_cal_pitch)/1000000.0*s;
 st.per_yaw=per_y;st.per_pitch=per_p;
 if(per_y==0||per_p==0){rcs_rest_x=0;rcs_rest_y=0;return "Needs the mouse scale: let the aimbot lock on an enemy once";}
 if(dx>10||dx<-10||dy>10||dy<-10)return "Ready";
 std::string block="";
 if(!locked)block="the game's cursor is free";else if(!rcs_front.check(rcs_pid,now))block="the game is not in front";
 if(!block.empty()){rcs_rest_x=0;rcs_rest_y=0;if(dx!=0||dy!=0){rcs_dbg_paused+=1;st.missed+=1;st.missed_why=block;}return "Paused: "+block;}
 if(aim_engaged.load()!=0){if(dx!=0||dy!=0)rcs_dbg_held+=1;rcs_rest_x=0;rcs_rest_y=0;return "Holding off: the aimbot is aiming";}
 if(rcs_burst>0&&rcs_burst<=static_cast<uint64>(settings.rcs_start_after)){rcs_skip_x+=dx;rcs_skip_y+=dy;dx=0;dy=0;}
 else{dx=rcs_absorb(dx,rcs_skip_x);dy=rcs_absorb(dy,rcs_skip_y);}
 if(dx!=0||dy!=0){
  float64 kv=settings.rcs_vertical*0.01*rcs_k,kh=settings.rcs_horizontal*0.01*rcs_k;
  rcs_rest_x+=-dy*kh/per_y;rcs_rest_y+=-dx*kv/per_p;
  st.pulled_x+=absf(dy)*kh;st.pulled_y+=absf(dx)*kv;rcs_shot_us=now;
 }
 float64 sm=settings.rcs_smooth<1?1.0:settings.rcs_smooth;
 float64 wx=rcs_rest_x/sm,wy=rcs_rest_y/sm;
 if(wx>-1&&wx<1&&(rcs_rest_x>=1||rcs_rest_x<=-1)){if(rcs_rest_x>0)wx=1.0;else wx=-1.0;}
 if(wy>-1&&wy<1&&(rcs_rest_y>=1||rcs_rest_y<=-1)){if(rcs_rest_y>0)wy=1.0;else wy=-1.0;}
 int64 mx=static_cast<int64>(wx),my=static_cast<int64>(wy);
 rcs_rest_x-=static_cast<float64>(mx);rcs_rest_y-=static_cast<float64>(my);
 if(mx!=0||my!=0){mouse_move_relative(mx,my);st.moves+=1;rcs_dbg_mx+=absf(static_cast<float64>(mx));rcs_dbg_my+=absf(static_cast<float64>(my));}
 return now<rcs_shot_us+300000?"Pulling back":"Ready";
}
bool rcs_log_on=false;uint64 rcs_log_us=0,rcs_log_begin=0,rcs_log_looks=0,rcs_k0=0,rcs_h0=0,rcs_p0=0;
float64 rcs_log_x0=0,rcs_log_y0=0,rcs_log_px=0,rcs_log_py=0,rcs_a0=0,rcs_b0=0,rcs_c0=0,rcs_d0=0;
std::string rcs_tick(uint64 now,RcsStatus& st){
 float64 x0=rcs_last_x,y0=rcs_last_y,a0=rcs_dbg_path_x,b0=rcs_dbg_path_y,c0=rcs_dbg_mx,d0=rcs_dbg_my;uint64 k0=rcs_dbg_kicks,h0=rcs_dbg_held,p0=rcs_dbg_paused;bool had=rcs_have;
 std::string state=rcs_tick_core(now,st);
 beat_rcs.store(static_cast<int64>(now));
 if(!had||!rcs_have){rcs_log_on=false;return state;}
 if(rcs_last_x!=x0||rcs_last_y!=y0||rcs_dbg_kicks!=k0){
  if(!rcs_log_on){rcs_log_on=true;rcs_log_begin=now;rcs_log_looks=0;rcs_log_x0=x0;rcs_log_y0=y0;rcs_log_px=0;rcs_log_py=0;rcs_k0=k0;rcs_h0=h0;rcs_p0=p0;rcs_a0=a0;rcs_b0=b0;rcs_c0=c0;rcs_d0=d0;}
  rcs_log_us=now;
  if(absf(rcs_last_x-rcs_log_x0)>absf(rcs_log_px))rcs_log_px=rcs_last_x-rcs_log_x0;
  if(absf(rcs_last_y-rcs_log_y0)>absf(rcs_log_py))rcs_log_py=rcs_last_y-rcs_log_y0;
 }
 if(!rcs_log_on)return state;
 rcs_log_looks+=1;
 if(now<rcs_log_us+500000)return state;
 rcs_log_on=false;
 float64 path_p=rcs_dbg_path_x-rcs_a0,path_y=rcs_dbg_path_y-rcs_b0;
 if(path_p+path_y<0.3)return state;
 float64 pp=absf(st.per_pitch),py=absf(st.per_yaw);
 log_later("recoil: "+std::to_string(rcs_dbg_kicks-rcs_k0)+" shots in "+ms_text(rcs_log_us-rcs_log_begin)+", view turned by the game: pitch "+deg_text(path_p)+" yaw "+deg_text(path_y)+" deg (peak "+deg_text(rcs_log_px)+" / "+deg_text(rcs_log_py)+"); mouse pulled: pitch "+deg_text((rcs_dbg_my-rcs_d0)*pp)+" yaw "+deg_text((rcs_dbg_mx-rcs_c0)*py)+" deg ("+std::to_string(static_cast<int64>(rcs_dbg_my-rcs_d0))+" / "+std::to_string(static_cast<int64>(rcs_dbg_mx-rcs_c0))+" counts); looks "+std::to_string(rcs_log_looks)+", left to the aimbot "+std::to_string(rcs_dbg_held-rcs_h0)+", paused "+std::to_string(rcs_dbg_paused-rcs_p0)+"; "+state);
 return state;
}
RcsStatus rcs_work;
void rcs_callback(int64 data){
 if(loaded.load()==0)return;
 uint64 now=static_cast<uint64>(mono_us());std::string state="Off";RcsStatus& st=rcs_work;
 try{state=rcs_tick(now,st);}catch(...){rcs_mem.close();rcs_idle();state="Error; retrying";}
 st.ticks+=1;if(now>=st.rate_since+1000000){st.rate=st.ticks;st.ticks=0;st.rate_since=now;}
 {
  lock_guard g=lock_guard(rcs_gate);
  rcs_status.state=state;rcs_status.missed_why=st.missed_why;rcs_status.per_yaw=st.per_yaw;rcs_status.per_pitch=st.per_pitch;
  rcs_status.pulled_x=st.pulled_x;rcs_status.pulled_y=st.pulled_y;rcs_status.moves=st.moves;rcs_status.rate=st.rate;
  rcs_status.missed=st.missed;rcs_status.burst=st.burst;
 }
 sleep_us(settings.rcs?1000:50000);
}
struct Trace {float64 ax=0,ay=0,az=0,bx=0,by=0,bz=0;uint64 us=0;bool hit=false,enemy=false;std::vector<float64> marks;};
mutex trace_gate;std::vector<Trace> traces;atomic_int64 trace_count=atomic_int64(0);
std::vector<Trace> read_traces(){lock_guard g=lock_guard(trace_gate);return traces;}
Mem trace_mem;uint64 trace_pid=0,trace_fps=0,trace_view=0,trace_sys=0;int64 trace_seen_ver=-1;float64 trace_force=0;bool trace_have=false;std::vector<uint8> trace_last;uint64 trace_last_us=0;bool trace_fresh=false;
const uint64 TRACE_MOST=96,TRACE_STILL_US=2000,TRACE_MARKS=4;
void trace_add(const Trace& t,uint64 now,uint64 keep_us){
 lock_guard g=lock_guard(trace_gate);
 std::vector<Trace> next;
 for(uint64 i=0;i<traces.size();i+=1)if(now<traces[i].us+keep_us&&traces.size()-i<TRACE_MOST)next.push_back(traces[i]);
 next.push_back(t);traces=next;
}
const float64 TRACE_LIMB_M=0.15;
std::vector<AimTarget> trace_targets;std::map<uint64,float64> trace_hp;uint64 trace_hp_us=0;
struct TracePending {uint64 shot_us=0,mark=0,id=0,hp_addr=0,until_us=0;float64 before=0;};
std::vector<TracePending> trace_pending;
void trace_set_damage(uint64 shot_us,uint64 mark,float64 damage,bool kill){
 lock_guard g=lock_guard(trace_gate);
 for(uint64 i=0;i<traces.size();i+=1)if(traces[i].us==shot_us&&traces[i].marks.size()>=mark*5+5){traces[i].marks[mark*5+3]=damage;traces[i].marks[mark*5+4]=kill?1.0:0.0;}
}
int64 trace_settle(const TracePending& p){
 std::vector<uint8> b;if(!trace_mem.read(p.hp_addr,4,b))return -1;
 float64 hp=f32_at(b,0,0);if(!(hp<p.before-0.0005))return 0;
 float64 left=hp<0?0:hp;trace_set_damage(p.shot_us,p.mark,p.before-left,hp<=0);trace_hp[p.id]=hp;return 1;
}
void trace_health(uint64 now){
 std::vector<TracePending> keep;
 for(uint64 i=0;i<trace_pending.size();i+=1){int64 r=trace_settle(trace_pending[i]);if(r==0&&now<trace_pending[i].until_us)keep.push_back(trace_pending[i]);}
 trace_pending=keep;
 if(now<trace_hp_us)return;
 trace_hp_us=now+50000;std::vector<uint8> b;
 if(trace_hp.size()>512)trace_hp.clear();
 for(uint64 i=0;i<trace_targets.size();i+=1){
  const AimTarget& t=trace_targets[i];if(t.hp_addr==0)continue;
  bool waiting=false;for(uint64 k=0;k<trace_pending.size();k+=1)if(trace_pending[k].id==t.id)waiting=true;
  if(!waiting&&trace_mem.read(t.hp_addr,4,b))trace_hp[t.id]=f32_at(b,0,0);
 }
}
float64 seg_point(float64 ax,float64 ay,float64 az,float64 bx,float64 by,float64 bz,float64 px,float64 py,float64 pz,float64& qx,float64& qy,float64& qz){
 float64 dx=bx-ax,dy=by-ay,dz=bz-az;float64 l2=dx*dx+dy*dy+dz*dz;float64 k=l2>0.000001?((px-ax)*dx+(py-ay)*dy+(pz-az)*dz)/l2:0.0;
 if(k<0)k=0;if(k>1)k=1;
 qx=ax+dx*k;qy=ay+dy*k;qz=az+dz*k;return std::sqrt((px-qx)*(px-qx)+(py-qy)*(py-qy)+(pz-qz)*(pz-qz));
}
void trace_enemy(Trace& t,float64 ox,float64 oy,float64 oz,uint64 now){
 std::vector<uint8> b;float64 qx=0,qy=0,qz=0;
 for(uint64 i=0;i<trace_targets.size()&&t.marks.size()<TRACE_MARKS*5;i+=1){
  const AimTarget& e=trace_targets[i];
  if(!trace_mem.read(e.handle+oPosition,12,b))continue;
  if(seg_point(ox,oy,oz,t.bx,t.by,t.bz,f32_at(b,0,0),f32_at(b,4,0)+1.0,f32_at(b,8,0),qx,qy,qz)>5.0)continue;
  bool on=false;float64 best=0,mx=0,my=0,mz=0;
  for(uint64 k=0;k<e.shape_at.size();k+=1){
   float64 cx=0,cy=0,cz=0,cr=0;if(!limb_collider(trace_mem,e.shape_at[k],cx,cy,cz,cr))continue;
   float64 d=seg_point(ox,oy,oz,t.bx,t.by,t.bz,cx,cy,cz,qx,qy,qz)-cr;
   if(d<TRACE_LIMB_M&&(!on||d<best)){on=true;best=d;mx=qx;my=qy;mz=qz;}
  }
  if(!on)continue;
  t.enemy=true;uint64 mark=t.marks.size()/5;
  t.marks.push_back(mx);t.marks.push_back(my);t.marks.push_back(mz);t.marks.push_back(-1.0);t.marks.push_back(0.0);
  if(e.hp_addr==0||!trace_hp.contains(e.id))continue;
  TracePending p;p.shot_us=t.us;p.mark=mark;p.id=e.id;p.hp_addr=e.hp_addr;p.before=trace_hp[e.id];p.until_us=now+300000;
  if(p.before>0)trace_pending.push_back(p);
 }
}
std::string sd_rows="";uint64 sd_row_n=0;
std::string milli(int64 v){std::string o="";if(v<0){o="-";v=0-v;}std::string f=std::to_string(v%1000);while(f.size()<3)f="0"+f;return o+std::to_string(v/1000)+"."+f;}
uint64 sd_n=0,sd_1=0,sd_3=0,sd_far=0,sd_cross=0,sd_led=0,sd_last=0;float64 sd_worst=0,sd_sum=0;
void silent_diag_flush(uint64 now){
 if(sd_n==0||now<sd_last+1500000)return;
 log_later("silent: "+std::to_string(sd_n)+" shots, off the held point by under 1 deg: "+std::to_string(sd_1)+", 1 to 3: "+std::to_string(sd_3)+", more: "+std::to_string(sd_far)+" (of those along the crosshair: "+std::to_string(sd_cross)+"); mean "+fixed1(sd_sum/static_cast<float64>(sd_n)*10.0)+" worst "+fixed1(sd_worst*10.0)+" tenths of a deg; by the angles "+std::to_string(sd_led)+"; fov "+fixed1(settings.aim_silent_fov)+"; follow "+std::to_string(settings.aim_silent_lead?1:0)+" | each shot: error yaw pitch / view turn before (ms ago) yaw pitch / the turn before that:"+sd_rows);
 sd_rows="";sd_row_n=0;
 sd_n=0;sd_1=0;sd_3=0;sd_far=0;sd_cross=0;sd_led=0;sd_worst=0;sd_sum=0;
}
void silent_diag_shot(uint64 now,float64 ox,float64 oy,float64 oz,float64 dx,float64 dy,float64 dz,float64 fx,float64 fy,float64 fz){
 int64 live=silent_live_us.load();if(live==0||static_cast<int64>(now)-live>150000)return;
 float64 tx=static_cast<float64>(silent_sx.load())/1000.0-ox,ty=static_cast<float64>(silent_sy.load())/1000.0-oy,tz=static_cast<float64>(silent_sz.load())/1000.0-oz;
 float64 tl=std::sqrt(tx*tx+ty*ty+tz*tz),fl=std::sqrt(fx*fx+fy*fy+fz*fz);if(tl<0.01||fl<0.000001)return;
 float64 c=(dx*tx+dy*ty+dz*tz)/tl;if(c>1)c=1;if(c<-1)c=-1;float64 a=std::acos(c)*DEG;
 float64 c2=(dx*fx+dy*fy+dz*fz)/fl;if(c2>1)c2=1;if(c2<-1)c2=-1;float64 a2=std::acos(c2)*DEG;
 if(sd_row_n<14){
  sd_row_n+=1;float64 sy=0,sp=0,ty2=0,tp2=0;view_angles(dx,dy,dz,sy,sp);view_angles(tx,ty,tz,ty2,tp2);float64 ey=sy-ty2;if(ey>180)ey-=360;if(ey<-180)ey+=360;
  int64 n64=static_cast<int64>(now);
  sd_rows+=" ["+milli(static_cast<int64>(ey*1000.0))+" "+milli(static_cast<int64>((sp-tp2)*1000.0))+" / "+std::to_string((n64-turn_us.load())/1000)+"ms "+milli(turn_y.load())+" "+milli(turn_p.load())+" / "+std::to_string((n64-turn2_us.load())/1000)+"ms "+milli(turn2_y.load())+" "+milli(turn2_p.load())+"]";
 }
 sd_n+=1;sd_last=now;sd_sum+=a;if(a>sd_worst)sd_worst=a;
 if(a<1.0)sd_1+=1;else if(a<3.0)sd_3+=1;else{sd_far+=1;if(a2<0.7)sd_cross+=1;}
 if(silent_led.load()!=0)sd_led+=1;
}
void trace_tick(uint64 now){
 silent_diag_flush(now);
 if(!settings.tracer){trace_have=false;return;}
 int64 ver=aim_link_ver.load();
 if(ver!=trace_seen_ver){AimLink A=read_aim_link();trace_targets=A.targets;trace_pid=A.pid;trace_fps=A.fps;trace_view=A.view;trace_seen_ver=ver;}
 uint64 shot_at=static_cast<uint64>(shot_data_at.load());
 if(trace_pid==0||trace_fps==0||trace_view==0||oRecoilSys==0||oRecForce==0||shot_at==0){trace_have=false;return;}
 if(trace_mem.pid!=trace_pid&&!trace_mem.open(trace_pid)){trace_have=false;return;}
 uint64 rs=trace_mem.q(trace_fps+oRecoilSys);std::vector<uint8> c,b;
 if(!pointer(rs)||!trace_mem.read(rs+oRecForce,8,c)){trace_have=false;return;}
 float64 fx=f32_at(c,0,0),fy=f32_at(c,4,0);float64 f=std::sqrt(fx*fx+fy*fy);
 trace_health(now);
 uint64 hd=trace_mem.q(shot_at);if(!pointer(hd)||!trace_mem.read(hd+0x10,0x60,b))return;
 if(rs!=trace_sys||!trace_have){trace_sys=rs;trace_have=true;trace_force=f;trace_last=b;return;}
 if(b!=trace_last){trace_last=b;trace_last_us=now;trace_fresh=true;return;}
 if(!trace_fresh||now<trace_last_us+TRACE_STILL_US)return;
 trace_fresh=false;
 uint64 me=static_cast<uint64>(local_agent.load());if(me!=0&&le(b,0x58,8)!=me)return;
 std::vector<float64> M,cam;if(!game_view(trace_mem,trace_view,M,cam)||M.size()!=16||cam.size()!=3)return;
 float64 dx=f32_at(b,0x4c,0),dy=f32_at(b,0x50,0),dz=f32_at(b,0x54,0);float64 dl=std::sqrt(dx*dx+dy*dy+dz*dz);
 if(dl<0.9||dl>1.1)return;
 silent_diag_shot(now,cam[0],cam[1],cam[2],dx/dl,dy/dl,dz/dl,M[3],M[7],M[11]);
 float64 hx=f32_at(b,0x20,0),hy=f32_at(b,0x24,0),hz=f32_at(b,0x28,0),hd_m=f32_at(b,0x3c,0);
 Trace t;t.us=now;
 float64 ex=cam[0]+dx*hd_m-hx,ey=cam[1]+dy*hd_m-hy,ez=cam[2]+dz*hd_m-hz;
 if(hd_m>0.05&&hd_m<1000.0&&ex*ex+ey*ey+ez*ez<1.0){t.bx=hx;t.by=hy;t.bz=hz;t.hit=true;}
 else{t.bx=cam[0]+dx*60.0;t.by=cam[1]+dy*60.0;t.bz=cam[2]+dz*60.0;}
 float64 al=std::sqrt(M[0]*M[0]+M[4]*M[4]+M[8]*M[8]),bl=std::sqrt(M[1]*M[1]+M[5]*M[5]+M[9]*M[9]);if(al<0.000001||bl<0.000001)return;
 t.ax=cam[0]+dx*0.4+M[0]/al*0.10-M[1]/bl*0.12;t.ay=cam[1]+dy*0.4+M[4]/al*0.10-M[5]/bl*0.12;t.az=cam[2]+dz*0.4+M[8]/al*0.10-M[9]/bl*0.12;
 trace_enemy(t,cam[0],cam[1],cam[2],now);
 trace_add(t,now,static_cast<uint64>(settings.tracer_seconds*1000000.0));
 trace_health(now);
 trace_count.store(trace_count.load()+1);
}
uint64 hack_other_k=0,hack_other_g=0;
Mem hack_mem;Front hack_front;uint64 kHackTool=0,kHackGrid=0,oHackInv=0,oHackWield=0,oHackGame=0;bool hack_tried=false;
uint64 hack_click_us=0,hack_retry_us=0;int64 hack_click_level=-1,hack_seen_ver=-1;uint64 hack_pid=0;
atomic_int64 hack_clicks=atomic_int64(0),hack_state=atomic_int64(0),hack_level=atomic_int64(0);
std::string hack_note="";uint64 hack_note_us=0,hack_note_n=0;int64 hack_note_level=-99,hack_note_s0=-1,hack_note_s1=-1,hack_note_state=-1;bool hack_note_done=false;
void hack_say(uint64 now,const std::string& what){
 if(hack_note_us==0){hack_note_us=now;hack_note="";hack_note_n=0;}
 if(hack_note_n>=40)return;hack_note_n+=1;hack_note+=" | "+std::to_string((now-hack_note_us)/1000)+" ms "+what;
}
void hack_flush(const std::string& how){
 if(hack_note_us==0)return;log_later("hack ("+how+"):"+hack_note);
 hack_note_us=0;hack_note="";hack_note_level=-99;hack_note_s0=-1;hack_note_s1=-1;hack_note_state=-1;hack_note_done=false;
}
bool hack_tick(uint64 now){
 if(!settings.auto_hack){hack_state.store(0);return false;}
 int64 ver=aim_link_ver.load();if(ver!=hack_seen_ver){AimLink A=read_aim_link();hack_pid=A.pid;hack_seen_ver=ver;}
 uint64 me=static_cast<uint64>(local_agent.load());
 if(hack_pid==0||me==0){hack_state.store(1);return false;}
 if(hack_mem.pid!=hack_pid&&!hack_mem.open(hack_pid)){hack_state.store(1);return false;}
 if(oHackInv==0||oHackWield==0){
  if(hack_tried&&now<hack_retry_us)return false;
  hack_tried=true;hack_retry_us=now+2000000;hack_state.store(1);
  if(!il2_offset(hack_mem,il2_class_of(hack_mem,me),"Inventory",oHackInv))oHackInv=0;
  uint64 iv=oHackInv!=0?hack_mem.q(me+oHackInv):0;
  if(!pointer(iv)||!il2_offset(hack_mem,il2_class_of(hack_mem,iv),"m_wieldedItem",oHackWield))oHackWield=0;
  if(oHackInv==0||oHackWield==0)return false;
 }
 uint64 inv=hack_mem.q(me+oHackInv);uint64 tool=pointer(inv)?hack_mem.q(inv+oHackWield):0;uint64 tk=il2_class_of(hack_mem,tool);
 if(pointer(tk)&&tk!=kHackTool&&tk!=hack_other_k){if(il2_class_name(hack_mem,tk)=="HackingTool"){kHackTool=tk;oHackGame=0;}else hack_other_k=tk;}
 if(!pointer(tool)||kHackTool==0||tk!=kHackTool){hack_flush("tool put away");hack_state.store(1);hack_click_level=-1;return false;}
 if(oHackGame==0&&!il2_offset(hack_mem,kHackTool,"m_activeMinigame",oHackGame)){oHackGame=0;hack_state.store(1);return false;}
 uint64 g=hack_mem.q(tool+oHackGame);uint64 gk=il2_class_of(hack_mem,g);
 if(pointer(gk)&&gk!=kHackGrid&&gk!=hack_other_g){if(il2_class_name(hack_mem,gk)=="HackingMinigame_TimingGrid")kHackGrid=gk;else{hack_other_g=gk;hack_say(now,"a game of another kind: "+il2_class_name(hack_mem,gk));}}
 if(!pointer(g)||kHackGrid==0||gk!=kHackGrid){hack_state.store(2);return true;}
 std::vector<uint8> b;if(!hack_mem.read(g+0x10,0x58,b)){hack_state.store(2);return true;}
 int64 size=sx32(le(b,4,4)),s0=sx32(le(b,0x10,4)),s1=sx32(le(b,0x14,4)),level=sx32(le(b,0x40,4)),at=sx32(le(b,0x44,4)),dir=sx32(le(b,0x48,4));
 float64 pause=f32_at(b,0x50,0);bool done=le(b,0x55,1)!=0;
 hack_level.store(level);
 if(level!=hack_note_level||s0!=hack_note_s0||s1!=hack_note_s1){hack_note_level=level;hack_note_s0=s0;hack_note_s1=s1;hack_say(now,"round "+std::to_string(level)+" target "+std::to_string(s0)+".."+std::to_string(s1)+" of "+std::to_string(size)+" mark "+std::to_string(at)+" pause "+std::to_string(static_cast<int64>(pause*1000.0))+" ms");}
 if(done&&!hack_note_done){hack_note_done=true;hack_say(now,"DONE");}
 if(done){hack_state.store(5);return true;}
 if(size<2||size>200||s0<0||s1<s0||s1>=size||at<0||at>=size){hack_state.store(2);return true;}
 if(!hack_front.check(hack_pid,now)){if(hack_note_state!=4){hack_note_state=4;hack_say(now,"game not in front");}hack_state.store(4);return true;}
 hack_note_state=3;
 hack_state.store(3);
 int64 lo=s0,hi=s1;if(s1-s0>=2){if(dir>0)hi=s1-1;if(dir<0)lo=s0+1;}
 if(at<lo||at>hi)return true;
 if(level==hack_click_level&&now<hack_click_us)return true;
 hack_say(now,"CLICK round "+std::to_string(level)+" mark "+std::to_string(at)+" dir "+std::to_string(dir)+" pause "+std::to_string(static_cast<int64>(pause*1000.0))+" ms");
 mouse_left_click();hack_clicks.store(hack_clicks.load()+1);hack_click_level=level;hack_click_us=now+350000;
 return true;
}
Mem fog_mem;uint64 kFogVol=0,fog_vol=0,fog_retry_us=0,fog_pid=0;int64 fog_seen_ver=-1;bool fog_on=false;float64 fog_old_density=0,fog_old_boost=0;
const uint64 FOG_DENSITY=0x50,FOG_BOOST=0x78;
atomic_int64 fog_state=atomic_int64(0);
void fog_restore(){
 if(!fog_on)return;fog_on=false;
 if(pointer(fog_vol)&&kFogVol!=0&&il2_class_of(fog_mem,fog_vol)==kFogVol){
  fog_mem.put(fog_vol+FOG_DENSITY,f32_bits(fog_old_density),4);fog_mem.put(fog_vol+FOG_BOOST,f32_bits(fog_old_boost),4);
 }
 fog_vol=0;
}
void fog_tick(uint64 now){
 if(!settings.no_fog){fog_restore();fog_state.store(0);return;}
 int64 ver=aim_link_ver.load();if(ver!=fog_seen_ver){AimLink A=read_aim_link();fog_pid=A.pid;fog_seen_ver=ver;}
 if(fog_pid==0||local_agent.load()==0){fog_restore();fog_state.store(1);return;}
 if(fog_mem.pid!=fog_pid){fog_on=false;fog_vol=0;if(!fog_mem.open(fog_pid)){fog_state.store(1);return;}}
 if(kFogVol==0){if(now<fog_retry_us){fog_state.store(1);return;}fog_retry_us=now+2000000;kFogVol=il2_find_one("","PreLitVolume");if(kFogVol==0){fog_state.store(1);return;}}
 uint64 at=il2_static_addr(fog_mem,kFogVol,"<Current>k__BackingField");uint64 v=at!=0?fog_mem.q(at):0;
 if(!pointer(v)||il2_class_of(fog_mem,v)!=kFogVol||!pointer(fog_mem.q(v+NATIVE_PTR))){fog_on=false;fog_vol=0;fog_state.store(1);return;}
 if(v!=fog_vol){fog_on=false;fog_vol=v;}
 std::vector<uint8> b;if(!fog_mem.read(v+FOG_DENSITY,0x2c,b)){fog_state.store(1);return;}
 float64 d=f32_at(b,0,-1),h=f32_at(b,FOG_BOOST-FOG_DENSITY,-1);
 if(!(d>=0&&d<1.0&&h>=0&&h<10.0)){fog_state.store(1);return;}
 if(!fog_on){fog_old_density=d;fog_old_boost=h;fog_on=true;}
 else{if(d!=0)fog_old_density=d;if(h!=0)fog_old_boost=h;}
 if(d!=0)fog_mem.put(v+FOG_DENSITY,f32_bits(0.0),4);
 if(h!=0)fog_mem.put(v+FOG_BOOST,f32_bits(0.0),4);
 fog_state.store(2);
}
struct Strike {uint64 id=0;float64 dmg=0,charge=-1,dist=0,reach=0;bool melee=false,weak=false;};
mutex strike_gate;Strike strike_shared;
Strike read_strike(){lock_guard g=lock_guard(strike_gate);Strike s;s.id=strike_shared.id;s.dmg=strike_shared.dmg;s.charge=strike_shared.charge;s.dist=strike_shared.dist;s.reach=strike_shared.reach;s.melee=strike_shared.melee;s.weak=strike_shared.weak;return s;}
void strike_publish(const Strike& s){lock_guard g=lock_guard(strike_gate);strike_shared.id=s.id;strike_shared.dmg=s.dmg;strike_shared.charge=s.charge;strike_shared.dist=s.dist;strike_shared.reach=s.reach;strike_shared.melee=s.melee;strike_shared.weak=s.weak;}
Mem strike_mem;Front strike_front;std::vector<AimTarget> strike_targets;uint64 strike_pid=0,strike_view=0,strike_next_us=0,oStrikeInv=0,oStrikeWield=0,strike_retry_us=0;int64 strike_seen_ver=-1;
std::map<uint64,int64> strike_kind;bool strike_latch=false,strike_live=false;
atomic_int64 strike_clicks=atomic_int64(0),strike_state=atomic_int64(0);
float64 mix(float64 a,float64 b,float64 k){return a+(b-a)*k;}
float64 arch_f(uint64 a,uint64 k,const std::string& name,float64 fallback){uint64 o=class_offset(strike_mem,k,name);if(o==0)return fallback;float64 v=strike_mem.f(a+o,fallback);if(!(v>=0&&v<100000))return fallback;return v;}
void strike_tick(uint64 now){
 if(!(settings.dmg_preview||settings.melee_release||settings.melee_aim)){strike_charging.store(0);if(strike_live){strike_live=false;Strike e;strike_publish(e);}strike_state.store(0);return;}
 if(now<strike_next_us)return;strike_next_us=now+10000;
 int64 ver=aim_link_ver.load();if(ver!=strike_seen_ver){AimLink A=read_aim_link();strike_targets=A.targets;strike_pid=A.pid;strike_view=A.view;strike_seen_ver=ver;}
 uint64 me=static_cast<uint64>(local_agent.load());Strike out;
 if(strike_pid==0||me==0||strike_view==0){strike_state.store(1);if(strike_live){strike_live=false;strike_publish(out);}return;}
 if(strike_mem.pid!=strike_pid){oStrikeInv=0;oStrikeWield=0;strike_kind.clear();if(!strike_mem.open(strike_pid))return;}
 if(oStrikeInv==0||oStrikeWield==0){
  if(now<strike_retry_us)return;strike_retry_us=now+2000000;
  if(!il2_offset(strike_mem,il2_class_of(strike_mem,me),"Inventory",oStrikeInv))oStrikeInv=0;
  uint64 iv=oStrikeInv!=0?strike_mem.q(me+oStrikeInv):0;
  if(!pointer(iv)||!il2_offset(strike_mem,il2_class_of(strike_mem,iv),"m_wieldedItem",oStrikeWield))oStrikeWield=0;
  if(oStrikeInv==0||oStrikeWield==0)return;
 }
 uint64 inv=strike_mem.q(me+oStrikeInv);uint64 w=pointer(inv)?strike_mem.q(inv+oStrikeWield):0;uint64 wk=il2_class_of(strike_mem,w);
 int64 kind=0;
 if(pointer(wk)){
  if(strike_kind.contains(wk))kind=strike_kind[wk];
  else{
   if(strike_kind.size()>64)strike_kind.clear();
   if(il2_class_name(strike_mem,wk)=="MeleeWeaponFirstPerson")kind=1;
   else if(class_offset(strike_mem,wk,"<ArchetypeData>k__BackingField")!=0)kind=2;
   strike_kind[wk]=kind;
  }
 }
 if(kind==0){strike_charging.store(0);strike_latch=false;strike_state.store(1);if(strike_live){strike_live=false;strike_publish(out);}return;}
 float64 dmg=0,prec=1,back=1,sleeper=1,reach=120.0,charge=-1;bool charging=false;
 if(kind==1){
  uint64 a=strike_mem.q(w+class_offset(strike_mem,wk,"<MeleeArchetypeData>k__BackingField"));uint64 ak=il2_class_of(strike_mem,a);
  if(!pointer(ak)){strike_state.store(1);return;}
  uint64 so=class_offset(strike_mem,wk,"<CurrentStateName>k__BackingField"),lo=class_offset(strike_mem,wk,"m_states");
  int64 st=so!=0?sx32(strike_mem.d(w+so)):0;charging=st==7||st==9;
  float64 k=1.0;
  if(charging&&lo!=0){
   uint64 sobj=strike_mem.q(strike_mem.q(w+lo)+0x20+static_cast<uint64>(st)*8);uint64 sk=il2_class_of(strike_mem,sobj);
   uint64 eo=pointer(sk)?class_offset(strike_mem,sk,"m_elapsed"):0,mo=pointer(sk)?class_offset(strike_mem,sk,"m_maxDamageTime"):0;
   float64 el=eo!=0?strike_mem.f(sobj+eo,0):0,mx=mo!=0?strike_mem.f(sobj+mo,0):0;
   charge=mx>0.01?el/mx:1.0;if(charge<0)charge=0;if(charge>1)charge=1;k=charge*charge*charge;
  }
  dmg=mix(arch_f(a,ak,"<LightAttackDamage>k__BackingField",0),arch_f(a,ak,"<ChargedAttackDamage>k__BackingField",0),k);
  prec=mix(arch_f(a,ak,"<LightPrecisionMulti>k__BackingField",1),arch_f(a,ak,"<ChargedPrecisionMulti>k__BackingField",1),k);
  back=mix(arch_f(a,ak,"<LightBackstabberMulti>k__BackingField",1),arch_f(a,ak,"<ChargedBackstabberMulti>k__BackingField",1),k);
  sleeper=mix(arch_f(a,ak,"<LightSleeperMulti>k__BackingField",1),arch_f(a,ak,"<ChargedSleeperMulti>k__BackingField",1),k);
  reach=arch_f(a,ak,"<CameraDamageRayLength>k__BackingField",1.8);
 }
 else{
  uint64 a=strike_mem.q(w+class_offset(strike_mem,wk,"<ArchetypeData>k__BackingField"));uint64 ak=il2_class_of(strike_mem,a);
  if(!pointer(ak)){strike_state.store(1);return;}
  dmg=arch_f(a,ak,"Damage",0);prec=arch_f(a,ak,"PrecisionDamageMulti",1);
 }
 if(!charging)strike_latch=false;
 strike_charging.store(kind==1&&charging&&!strike_latch?1:0);strike_reach_cm.store(kind==1?static_cast<int64>(reach*100.0):0);strike_charge_pc.store(charging?static_cast<int64>(charge*100.0):-1);
 std::vector<float64> M,cam;if(!game_view(strike_mem,strike_view,M,cam)||M.size()!=16||cam.size()!=3)return;
 float64 l=std::sqrt(M[3]*M[3]+M[7]*M[7]+M[11]*M[11]);if(l<0.000001)return;
 float64 fx=M[3]/l,fy=M[7]/l,fz=M[11]/l,far=kind==1?40.0:120.0,best=1e9,near_t=1e9,nfx=0,nfy=0,nfz=0;int64 bt=-1,bl=-1,near_i=-1;float64 efx=0,efy=0,efz=0;std::vector<uint8> pb;
 for(uint64 i=0;i<strike_targets.size();i+=1){
  const AimTarget& t=strike_targets[i];if(!strike_mem.read(t.handle+oPosition,24,pb))continue;
  float64 dx=f32_at(pb,0,0)-cam[0],dy=f32_at(pb,4,0)+1.0-cam[1],dz=f32_at(pb,8,0)-cam[2];
  float64 along=dx*fx+dy*fy+dz*fz;if(along<-2.0||along>far+3.0)continue;
  float64 lat=dx*dx+dy*dy+dz*dz-along*along;
  if(along>0.3&&along<=far){float64 tn=std::sqrt(lat<0?0:lat)/along;if(tn<near_t){near_t=tn;near_i=static_cast<int64>(i);nfx=f32_at(pb,12,0);nfy=f32_at(pb,16,0);nfz=f32_at(pb,20,0);}}
  if(lat>9.0)continue;
  for(uint64 j=0;j<t.shape_at.size();j+=1){
   float64 x=0,y=0,z=0,r=0;if(!limb_collider(strike_mem,t.shape_at[j],x,y,z,r))continue;
   float64 ox=x-cam[0],oy=y-cam[1],oz=z-cam[2];float64 tp=ox*fx+oy*fy+oz*fz;if(tp<0)continue;
   float64 d2=ox*ox+oy*oy+oz*oz-tp*tp;if(d2>r*r)continue;
   float64 th=tp-std::sqrt(r*r-d2);if(th<0)th=0;
   if(th<best){best=th;bt=static_cast<int64>(i);bl=static_cast<int64>(j);efx=f32_at(pb,12,0);efy=f32_at(pb,16,0);efz=f32_at(pb,20,0);}
  }
 }
 bool direct=bt>=0;
 if(!direct&&near_i>=0&&near_t<0.58){
  const AimTarget& t=strike_targets[static_cast<uint64>(near_i)];float64 bq=1e9;
  for(uint64 j=0;j<t.shape_at.size();j+=1){
   float64 x=0,y=0,z=0,r=0;if(!limb_collider(strike_mem,t.shape_at[j],x,y,z,r))continue;
   float64 ox=x-cam[0],oy=y-cam[1],oz=z-cam[2];float64 tp=ox*fx+oy*fy+oz*fz;if(tp<0.1)continue;
   float64 d2=ox*ox+oy*oy+oz*oz-tp*tp;float64 q=(std::sqrt(d2<0?0:d2)-r)/tp;
   if(q<bq){bq=q;bt=near_i;bl=static_cast<int64>(j);best=tp;}
  }
  efx=nfx;efy=nfy;efz=nfz;
 }
 out.melee=kind==1;out.charge=charge;out.reach=reach;
 if(bt>=0&&best<=far){
  const AimTarget& t=strike_targets[static_cast<uint64>(bt)];bool weak=false;
  for(uint64 j=0;j<t.weak.size();j+=1)if(t.weak[j]==bl)weak=true;
  float64 d=dmg*aim_limb_mul(t,bl);if(weak)d*=prec;
  if(kind==2){
   uint64 a=strike_mem.q(w+class_offset(strike_mem,wk,"<ArchetypeData>k__BackingField"));uint64 fo=class_offset(strike_mem,il2_class_of(strike_mem,a),"DamageFalloff");
   if(fo!=0){float64 n=strike_mem.f(a+fo,0),f2=strike_mem.f(a+fo+4,0);if(f2>n&&n>=0&&best>n){float64 q=1.0-(best-n)/(f2-n);if(q<0.1)q=0.1;d*=q;}}
  }
  float64 dot=fx*efx+fy*efy+fz*efz;
  if(dot>0){float64 b=dot+0.25;if(b>1)b=1;d*=(1.0+b)*back;}
  if(kind==1&&sleeper!=1.0&&t.name.find("Scout")==std::string::npos&&enemy_state(strike_mem,t.handle)==STATE_ASLEEP)d*=sleeper;
  out.id=t.id;out.dmg=d;out.dist=best;out.weak=weak;
  if(kind==1&&settings.melee_release&&charging&&!strike_latch&&charge>=settings.melee_release_at/100.0-0.001&&direct&&best<=reach){
   bool go=!settings.melee_release_weak||weak;
   if(go&&settings.melee_release_kill){float64 hp=t.hp_addr!=0?strike_mem.f(t.hp_addr,-1):-1;go=hp>0&&d>=hp;}
   if(go){
    if(!strike_front.check(strike_pid,now)){strike_state.store(5);strike_live=true;strike_publish(out);return;}
    mouse_left_click();strike_latch=true;strike_clicks.store(strike_clicks.load()+1);
    log_later("melee release: charge "+std::to_string(static_cast<int64>(charge*100.0))+"% damage "+std::to_string(static_cast<int64>(d*10.0))+" tenths on "+t.name+" at "+std::to_string(static_cast<int64>(best*100.0))+" cm, reach "+std::to_string(static_cast<int64>(reach*100.0))+" cm, weak "+(weak?std::string("1"):std::string("0")));
   }
  }
 }
 if(kind==2)strike_state.store(6);else if(strike_latch)strike_state.store(4);else if(charging)strike_state.store(3);else strike_state.store(2);
 strike_live=true;strike_publish(out);
}
void trace_callback(int64 data){
 if(loaded.load()==0)return;
 try{trace_tick(static_cast<uint64>(mono_us()));}catch(...){trace_mem.close();trace_have=false;}
 try{fog_tick(static_cast<uint64>(mono_us()));}catch(...){fog_mem.close();}
 try{strike_tick(static_cast<uint64>(mono_us()));}catch(...){strike_mem.close();}
 bool tool=false;try{tool=hack_tick(static_cast<uint64>(mono_us()));}catch(...){hack_mem.close();}
 uint64 nap=100000;if(settings.auto_hack||settings.no_fog)nap=20000;if(settings.dmg_preview||settings.melee_release||settings.melee_aim)nap=10000;if(strike_state.load()==3)nap=2000;if(settings.tracer||tool)nap=500;
 sleep_us(nap);
}
void aim_callback(int64 data){
 if(loaded.load()==0)return;
 uint64 now=static_cast<uint64>(mono_us());std::string state="Off";AimStatus& st=aim_work;
 try{state=aim_tick(now,st);}catch(...){aim_mem.close();aim_release();st.locked=false;state="Error; retrying";}
 beat_aim.store(static_cast<int64>(now));silent_busy.store(silent_on?1:0);
 st.ticks+=1;if(now>=st.rate_since+1000000){st.rate=st.ticks;st.ticks=0;st.rate_since=now;}
 {
  lock_guard g=lock_guard(aim_status_gate);
  aim_status.state=state;aim_status.target=st.target;aim_status.locked=st.locked;aim_status.x=st.x;aim_status.y=st.y;aim_status.z=st.z;
  aim_status.radius=st.radius;aim_status.error=st.error;aim_status.sight=st.sight;aim_status.distance=st.distance;aim_status.moves=st.moves;aim_status.rate=st.rate;
  aim_status.per_yaw=st.per_yaw;aim_status.per_pitch=st.per_pitch;aim_status.multi=st.multi;
 }
 if(silent_on){
  uint64 end=static_cast<uint64>(mono_us())+SILENT_SPIN_US,next=0;
  while(loaded.load()!=0){uint64 n=static_cast<uint64>(mono_us());if(n>=end)break;if(n>=next){silent_lead();next=n+SILENT_GAP_US;}}
 }
 else sleep_us((settings.aim||aim_melee)?1000:(settings.melee_aim?10000:50000));
}
const std::string LOG_FILE="gtfo-esp-log.txt";
const bool LOG_TO_FILE=false;
struct Watch {std::string state="Not attached";uint64 losses=0;};
mutex watch_gate;Watch watch_shared;
Watch read_watch(){lock_guard g=lock_guard(watch_gate);return watch_shared;}
std::vector<std::string> watch_lines;bool watch_loaded=false,watch_lost=false,watch_fresh_tried=false;
uint64 watch_pid=0,watch_attach_us=0,watch_load_us=0,watch_since_us=0,watch_retry_us=0,watch_flags=7,watch_new=7,watch_new_ticks=0,watch_losses=0;
Front watch_front;
std::string two(uint64 n){std::string s=std::to_string(n);if(s.size()<2)s="0"+s;return s;}
std::string utc_text(){
 int64 us=now_us();if(us<=0)return "?";uint64 sec=static_cast<uint64>(us)/1000000;uint64 days=sec/86400,rem=sec%86400;
 uint64 z=days+719468;uint64 era=z/146097,doe=z%146097;uint64 yoe=(doe-doe/1460+doe/36524-doe/146096)/365;
 uint64 y=yoe+era*400,doy=doe-(365*yoe+yoe/4-yoe/100),mp=(5*doy+2)/153;uint64 d=doy-(153*mp+2)/5+1,mo=mp<10?mp+3:mp-9;if(mo<=2)y+=1;
 return std::to_string(y)+"-"+two(mo)+"-"+two(d)+" "+two(rem/3600)+":"+two((rem%3600)/60)+":"+two(rem%60)+"Z";
}
std::string span_text(uint64 us){uint64 s=us/1000000;if(s<120)return std::to_string(s)+" s";if(s<7200)return std::to_string(s/60)+" min";return std::to_string(s/3600)+" h "+std::to_string((s%3600)/60)+" min";}
void watch_log(const std::string& what){
 if(!watch_loaded){
  watch_loaded=true;
 }
 watch_lines.push_back(utc_text()+"  "+what);
 uint64 first=watch_lines.size()>200?watch_lines.size()-200:0;std::string text="";
 for(uint64 i=first;i<watch_lines.size();i+=1){text+=watch_lines[i];text+="\n";}
 if(!LOG_TO_FILE){if(watch_lines.size()>400){std::vector<std::string> keep;for(uint64 i=watch_lines.size()-200;i<watch_lines.size();i+=1)keep.push_back(watch_lines[i]);watch_lines=keep;}return;}
 try{std::filesystem::file_write(LOG_FILE,text);}catch(...){}
}
uint64 watch_probe(Mem& m){
 uint64 f=0;std::vector<uint8> b;uint64 base=0;try{base=m.p.base_address();}catch(...){base=0;}
 if(m.read(base,2,b)&&b[0]==0x4d&&b[1]==0x5a)f|=1;
 if(ga_base==0||(m.read(ga_base,2,b)&&b[0]==0x4d&&b[1]==0x5a))f|=2;
 if(kAgent==0||(m.read(kAgent+IL2_CLASS_NAME,8,b)&&addr_ok(le(b,0,8))))f|=4;
 return f;
}
std::string watch_describe(Mem& m,uint64 f,uint64 now){
 uint64 mods=0;try{std::vector<module_info_t> l=m.p.get_module_list();mods=l.size();}catch(...){mods=0;}
 bool alive=false;try{alive=m.p.alive();}catch(...){alive=false;}
 bool front=false;try{front=watch_front.check(m.pid,now);}catch(...){front=false;}
 std::string o="exe header ";if((f&1)!=0)o+="ok";else o+="FAIL";
 o+=", GameAssembly ";if(ga_base==0)o+="-";else if((f&2)!=0)o+="ok";else o+="FAIL";
 o+=", heap ";if(kAgent==0)o+="-";else if((f&4)!=0)o+="ok";else o+="FAIL";
 o+=", modules "+std::to_string(mods)+" | pid "+std::to_string(m.pid);if(alive)o+=" alive";else o+=" NOT alive";
 o+=", attached "+span_text(now-watch_attach_us)+", script loaded "+span_text(now-watch_load_us)+", game window ";
 if(watch_front.windows.empty())o+="none";else if(front)o+="in front";else o+="in the background";
 return o;
}
void watch_publish(const std::string& s){lock_guard g=lock_guard(watch_gate);watch_shared.state=s;watch_shared.losses=watch_losses;}
bool watch_tick(Mem& m,uint64 now){
 if(watch_load_us==0){watch_load_us=now;watch_log("script v"+VERSION+" loaded");}
 if(m.pid!=watch_pid){
  watch_pid=m.pid;watch_attach_us=now;watch_since_us=now;watch_flags=7;watch_new=7;watch_new_ticks=0;watch_lost=false;watch_fresh_tried=false;
  uint64 f0=watch_probe(m);watch_log("attached: "+watch_describe(m,f0,now));
 }
 if(watch_lost&&now>=watch_retry_us){
  watch_retry_us=now+5000000;uint64 pid=m.pid;
  if(m.open(pid)){if(!watch_fresh_tried&&watch_probe(m)==0){watch_fresh_tried=true;watch_log("a fresh handle did not help: "+watch_describe(m,0,now));}}
  else m.pid=pid;
 }
 uint64 f=watch_probe(m);
 if(f==watch_flags){watch_new_ticks=0;}
 else{
  if(f!=watch_new){watch_new=f;watch_new_ticks=0;}
  watch_new_ticks+=1;
  if(watch_new_ticks>=3){
   bool was_lost=watch_lost;watch_flags=f;watch_new_ticks=0;watch_lost=f==0;
   if(watch_lost){watch_losses+=1;watch_fresh_tried=false;watch_retry_us=now+5000000;watch_log("LOST after "+span_text(now-watch_since_us)+" of reading: "+watch_describe(m,f,now));}
   else if(was_lost){watch_log("readable again after "+span_text(now-watch_since_us)+": "+watch_describe(m,f,now));game_forget();resolved=false;}
   else watch_log("changed: "+watch_describe(m,f,now));
   watch_since_us=now;
  }
 }
 if(watch_lost){
  watch_publish("LOST for "+span_text(now-watch_since_us)+": PCX reads nothing from the game  |  "+std::to_string(watch_losses)+" times"+(LOG_TO_FILE?"  |  "+LOG_FILE:std::string("")));
  if(LOG_TO_FILE)set_problem("PCX stopped reading the game's memory: restart PCX (details in "+LOG_FILE+")");else set_problem("PCX stopped reading the game's memory: restart PCX");
  return false;
 }
 std::string s="Reading fine for "+span_text(now-watch_since_us);if(watch_flags!=7)s="Partly readable for "+span_text(now-watch_since_us)+" (some pages are out)";
 watch_publish(s+"  |  lost "+std::to_string(watch_losses)+" times");
 return true;
}
void scan_tick(){
 uint64 now=static_cast<uint64>(mono_us());
 if(scan_mem.pid!=0&&!scan_mem.alive()){forget_process();set_status(TARGET+" exited");}
 if(scan_mem.pid==0){
  if(now<next_attach_us)return;next_attach_us=now+2000000;
  if(!attach()){set_status("Waiting for "+TARGET);scan_mem.close();return;}
 }
 if(!watch_tick(scan_mem,now))return;
 if(!resolved){resolved=game_resolve(scan_mem);if(!resolved)return;}
 std::vector<Target> found;aim_found.clear();
 if(!game_scan(scan_mem,found))return;
 uint64 view=game_view_source(scan_mem);game_window(scan_mem);
 combat_resolve(scan_mem);{uint64 fps=aim_camera_source(scan_mem);recoil_resolve(scan_mem,fps);publish_aim_link(scan_mem.pid,fps,view);}
 {lock_guard g=lock_guard(gate);
  shared.targets=found;shared.view=view;shared.win_x=gw_x;shared.win_y=gw_y;shared.win_w=gw_w;shared.win_h=gw_h;shared.frame+=1;shared.scan_us=static_cast<uint64>(mono_us())-now;
  shared.problem=false;shared.status=view==0?"No camera (menu or loading?)":"Running";}
 game_scan_items(scan_mem);
}
uint64 scan_prev_us=0;
void scan_callback(int64 data){
 if(loaded.load()==0)return;
 uint64 begin=static_cast<uint64>(mono_us());
 if(scan_prev_us!=0&&begin>scan_prev_us+1500000)log_later("scan was away for "+ms_text(begin-scan_prev_us)+" (it runs every 200 ms) | "+beat_text(begin));
 try{scan_tick();}catch(...){forget_process();set_status("Scan error; retrying");}
 uint64 done=static_cast<uint64>(mono_us());scan_prev_us=done;beat_scan.store(static_cast<int64>(done));
 if(done>begin+800000)log_later("scan took "+ms_text(done-begin));
 {
  std::vector<std::string> notes;{lock_guard g=lock_guard(log_gate);notes=log_queue;log_queue.clear();}
  for(uint64 i=0;i<notes.size();i+=1)watch_log(notes[i]);
 }
 for(uint64 i=0;i<4&&loaded.load()!=0;i+=1)sleep_us(50000);
}
Mem paint_mem;int64 font=0;bool font_tried=false;
float64 view_x=0,view_y=0;
bool project(const std::vector<float64>& M,float64 x,float64 y,float64 z,float64 W,float64 H,float64& sx,float64& sy){
 float64 cx=M[0]*x+M[4]*y+M[8]*z+M[12],cy=M[1]*x+M[5]*y+M[9]*z+M[13],cw=M[3]*x+M[7]*y+M[11]*z+M[15];
 if(cw<0.01)return false;sx=view_x+(cx/cw+1.0)*0.5*W;sy=view_y+(1.0-cy/cw)*0.5*H;return true;
}
color with_a(color c,float64 a){if(a>=0.999)return c;if(a<0)a=0;return color(c.r,c.g,c.b,static_cast<uint8>(static_cast<float64>(c.a)*a));}
void load_font(){
 if(font_tried)return;font_tried=true;
 std::vector<std::string> faces={"msyh.ttc","simhei.ttf","Deng.ttf"};
 for(uint64 i=0;i<faces.size()&&font==0;i+=1){try{font=render::create_font("C:/Windows/Fonts/"+faces[i],18.0,true,false,{});}catch(...){font=0;}}
 if(font==0)font=render::get_font18();
}
bool toggle_key_down=false;
void poll_toggle_key(){
 int64 k=settings.toggle_key;if(k<=0||k>255){toggle_key_down=false;return;}
 bool down=key_down(k);
 if(down&&!toggle_key_down&&!eui::host_visible())settings.enabled=!settings.enabled;
 toggle_key_down=down;
}
struct Box {bool ok=false;float64 x=0,y=0,w=0,h=0,dist=-1;std::vector<float64> px;};
Box corner_box(const std::vector<float64>& C,float64 cx,float64 cy,float64 cz,const std::vector<float64>& M,const std::vector<float64>& cam,float64 W,float64 H);
Box world_box(float64 x0,float64 y0,float64 z0,float64 x1,float64 y1,float64 z1,float64 cx,float64 cy,float64 cz,float64 yc,float64 ys,const std::vector<float64>& M,const std::vector<float64>& cam,float64 W,float64 H){
 std::vector<float64> C;
 for(uint64 n=0;n<8;n+=1){
  float64 lx=(n&1)!=0?x1:x0,lz=(n&4)!=0?z1:z0;
  C.push_back(cx+lx*yc+lz*ys);C.push_back(cy+((n&2)!=0?y1:y0));C.push_back(cz-lx*ys+lz*yc);
 }
 return corner_box(C,cx,cy,cz,M,cam,W,H);
}
Box corner_box(const std::vector<float64>& C,float64 cx,float64 cy,float64 cz,const std::vector<float64>& M,const std::vector<float64>& cam,float64 W,float64 H){
 Box b;float64 lo_x=1e30,lo_y=1e30,hi_x=-1e30,hi_y=-1e30;if(C.size()!=24)return b;
 for(uint64 n=0;n<8;n+=1){
  float64 sx=0,sy=0;
  if(!project(M,C[n*3],C[n*3+1],C[n*3+2],W,H,sx,sy))return b;
  b.px.push_back(sx);b.px.push_back(sy);
  if(sx<lo_x)lo_x=sx;if(sx>hi_x)hi_x=sx;if(sy<lo_y)lo_y=sy;if(sy>hi_y)hi_y=sy;
 }
 float64 L=view_x,T=view_y,R=view_x+W,B=view_y+H;if(hi_x<L||lo_x>R||hi_y<T||lo_y>B)return b;
 float64 mx=10,my=24;if(lo_x<L+mx)lo_x=L+mx;if(lo_y<T+my)lo_y=T+my;if(hi_x>R-mx)hi_x=R-mx;if(hi_y>B-my)hi_y=B-my;
 if(hi_x-lo_x<6){float64 c=(lo_x+hi_x)*0.5;lo_x=c-3;hi_x=c+3;}if(hi_y-lo_y<6){float64 c=(lo_y+hi_y)*0.5;lo_y=c-3;hi_y=c+3;}
 b.ok=true;b.x=lo_x;b.y=lo_y;b.w=hi_x-lo_x;b.h=hi_y-lo_y;
 if(cam.size()==3){float64 dx=cx-cam[0],dy=cy-cam[1],dz=cz-cam[2];b.dist=std::sqrt(dx*dx+dy*dy+dz*dz);}
 return b;
}
void corner_bars(float64 x,float64 y,float64 w,float64 h,float64 t,float64 lx,float64 ly,color c){
 render::draw_rect_filled(vec2(x,y),vec2(lx,t),c,0.0,0);render::draw_rect_filled(vec2(x,y),vec2(t,ly),c,0.0,0);
 render::draw_rect_filled(vec2(x+w-lx,y),vec2(lx,t),c,0.0,0);render::draw_rect_filled(vec2(x+w-t,y),vec2(t,ly),c,0.0,0);
 render::draw_rect_filled(vec2(x,y+h-t),vec2(lx,t),c,0.0,0);render::draw_rect_filled(vec2(x,y+h-ly),vec2(t,ly),c,0.0,0);
 render::draw_rect_filled(vec2(x+w-lx,y+h-t),vec2(lx,t),c,0.0,0);render::draw_rect_filled(vec2(x+w-t,y+h-ly),vec2(t,ly),c,0.0,0);
}
void draw_box(const Box& b,int64 style,color ink,float64 thick){
 if(style==BOX_3D&&b.px.size()==16){
  for(uint64 pass=0;pass<2;pass+=1){
   color c=pass==0?color(4,10,18,150):ink;float64 t=pass==0?thick+1.6:thick;
   for(uint64 n=0;n<8;n+=1)for(uint64 bit=1;bit<8;bit*=2){
    if((n&bit)!=0)continue;uint64 o=n|bit;
    render::draw_line(vec2(b.px[n*2],b.px[n*2+1]),vec2(b.px[o*2],b.px[o*2+1]),c,t);
   }
  }
  return;
 }
 if(style==BOX_CORNERS){
  float64 t=thick<1?1:thick,x=b.x-t*0.5,y=b.y-t*0.5,w=b.w+t,h=b.h+t;
  float64 len=(w<h?w:h)*0.3;if(len<t+3)len=t+3;
  float64 lx=len>w*0.5?w*0.5:len,ly=len>h*0.5?h*0.5:len;
  corner_bars(x-1,y-1,w+2,h+2,t+2,lx+2,ly+2,color(4,10,18,160));corner_bars(x,y,w,h,t,lx,ly,ink);
  return;
 }
 render::draw_rect(vec2(b.x,b.y),vec2(b.w,b.h),color(4,10,18,160),thick+1.6,0.0,0);
 render::draw_rect(vec2(b.x,b.y),vec2(b.w,b.h),ink,thick,0.0,0);
}
color health_color(float64 f){
 if(f>0.5){float64 k=(f-0.5)*2.0;return color(static_cast<uint8>(250.0-160.0*k),static_cast<uint8>(204.0+20.0*k),static_cast<uint8>(60.0+30.0*k),245);}
 float64 k=f*2.0;return color(static_cast<uint8>(240.0+10.0*k),static_cast<uint8>(70.0+134.0*k),static_cast<uint8>(70.0-10.0*k),245);
}
void draw_health(const Box& b,float64 f){
 if(f<0)f=0;if(f>1)f=1;
 float64 h=b.h<24?24:b.h,top=b.y+b.h*0.5-h*0.5,x=b.x-7;
 render::draw_rect_filled(vec2(x-1,top-1),vec2(5,h+2),color(4,10,18,170),1.0,0);
 render::draw_rect_filled(vec2(x,top),vec2(3,h),color(40,46,54,230),0.0,0);
 float64 fill=h*f;if(fill>0){if(fill<1)fill=1;render::draw_rect_filled(vec2(x,top+h-fill),vec2(3,fill),health_color(f),0.0,0);}
}
void draw_label(const std::string& text,float64 cx,float64 y,color ink,float64 px);
void draw_strike(const Box& b,float64 hp,float64 hp_max,const Strike& k,float64 px){
 if(!(hp>0)||!(hp_max>0)||!(k.dmg>0))return;
 float64 f=hp/hp_max;if(f>1)f=1;float64 left=hp-k.dmg;if(left<0)left=0;float64 g=left/hp_max;
 float64 h=b.h<24?24:b.h,top=b.y+b.h*0.5-h*0.5,x=b.x-9;
 render::draw_rect_filled(vec2(x-1,top-1),vec2(7,h+2),color(4,10,18,210),1.0,0);
 render::draw_rect_filled(vec2(x,top),vec2(5,h),color(40,46,54,235),0.0,0);
 float64 keep=h*g,lose=h*f-keep;
 if(keep>0)render::draw_rect_filled(vec2(x,top+h-keep),vec2(5,keep),health_color(g),0.0,0);
 uint64 ms=static_cast<uint64>(mono_us())/1000;float64 ph=static_cast<float64>(ms%700)/700.0;float64 a=ph<0.5?ph*2.0:(1.0-ph)*2.0;
 if(lose>0){if(lose<2)lose=2;render::draw_rect_filled(vec2(x,top+h-keep-lose),vec2(5,lose),color(255,255,255,static_cast<uint8>(70.0+a*150.0)),0.0,0);}
 bool kill=k.dmg>=hp;std::string text="";color ink=color(255,255,255,240);
 if(kill){text="KILL";ink=color(255,90,80,250);}
 else{int64 hits=static_cast<int64>(hp/k.dmg);if(static_cast<float64>(hits)*k.dmg<hp)hits+=1;text="-"+std::to_string(static_cast<int64>(k.dmg+0.5))+"  "+std::to_string(hits)+" hits";}
 if(k.weak)text+="  weak";
 if(k.melee){if(k.charge>=0)text+="  "+std::to_string(static_cast<int64>(k.charge*100.0))+"%";else text+="  full";if(k.dist>k.reach)text+="  far";}
 draw_label(text,b.x+b.w*0.5,b.y+b.h+16.0,ink,px);
}
void draw_label(const std::string& text,float64 cx,float64 y,color ink,float64 px){
 if(text.empty()||font==0)return;vec2 s=render::get_text_size(font,text,px);
 render::draw_text(text,vec2(cx-s.x*0.5,y),ink,font,1,color(0,0,0,220),1.0,px);
}
void draw_skeleton(const Target& t,const std::vector<float64>& lp,const std::vector<float64>& M,float64 W,float64 H,color ink){
 std::vector<float64> sp;std::vector<bool> ok;
 for(uint64 i=0;i+2<lp.size();i+=3){float64 sx=0,sy=0;bool o=project(M,lp[i],lp[i+1],lp[i+2],W,H,sx,sy);sp.push_back(sx);sp.push_back(sy);ok.push_back(o);}
 for(uint64 pass=0;pass<2;pass+=1){
  color c=pass==0?color(4,10,18,140):ink;float64 th=pass==0?2.6:1.2;
  for(uint64 i=0;i<t.limb_parent.size()&&i<ok.size();i+=1){
   int64 up=t.limb_parent[i];if(up<0||static_cast<uint64>(up)>=ok.size()||!ok[i]||!ok[static_cast<uint64>(up)])continue;
   uint64 j=static_cast<uint64>(up);render::draw_line(vec2(sp[i*2],sp[i*2+1]),vec2(sp[j*2],sp[j*2+1]),c,th);
  }
 }
}
color item_color(const Settings& cfg,int64 kind){
 if(kind==ITEM_PACK)return cfg.pack_color;if(kind==ITEM_CONSUMABLE)return cfg.consumable_color;if(kind==ITEM_KEY)return cfg.key_color;
 if(kind==ITEM_OBJECTIVE)return cfg.objective_color;if(kind==ITEM_ARTIFACT)return cfg.artifact_color;if(kind==ITEM_TERMINAL)return cfg.terminal_color;
 if(kind==ITEM_DOOR||kind==ITEM_BULKHEAD)return cfg.door_color;if(kind==ITEM_SCAN)return cfg.scan_color;if(kind==ITEM_SPITTER)return cfg.spitter_color;return cfg.container_color;
}
color item_ink(const Settings& cfg,const Item& it){
 if(it.kind==ITEM_ARTIFACT){
  if(it.name.size()>=4&&it.name.substr(0,4)=="Bold")return cfg.artifact_bold_color;
  if(it.name.size()>=10&&it.name.substr(0,10)=="Aggressive")return cfg.artifact_aggr_color;
 }
 return item_color(cfg,it.kind);
}
bool item_shown(const Settings& cfg,int64 kind){
 if(kind==ITEM_PACK)return cfg.item_packs;if(kind==ITEM_CONSUMABLE)return cfg.item_consumables;if(kind==ITEM_KEY)return cfg.item_keys;
 if(kind==ITEM_OBJECTIVE)return cfg.item_objective;if(kind==ITEM_ARTIFACT)return cfg.item_artifacts;if(kind==ITEM_TERMINAL)return cfg.item_terminals;
 if(kind==ITEM_BULKHEAD)return cfg.item_bulkheads;if(kind==ITEM_SPITTER)return cfg.item_spitters;
 if(kind==ITEM_DOOR)return cfg.item_doors;if(kind==ITEM_SCAN)return cfg.item_scans;return cfg.item_containers;
}
uint64 paint_items(const Shared& s,const Settings& cfg,const std::vector<float64>& M,const std::vector<float64>& cam,float64 W,float64 H){
 uint64 drawn=0;if(cam.size()!=3)return 0;
 std::vector<float64> used;
 for(uint64 i=0;i<s.items.size();i+=1){
  const Item& it=s.items[i];if(!item_shown(cfg,it.kind))continue;
  bool pick=is_pickup(it.kind);bool gbox=cfg.world.box,gnames=cfg.world.names,gdist=cfg.world.distance;int64 gtype=cfg.world.box_type;float64 gmax=cfg.world.max_distance;
  if(pick){gbox=cfg.item.box;gnames=cfg.item.names;gdist=cfg.item.distance;gtype=cfg.item.box_type;gmax=cfg.item.max_distance;}
  float64 dx=it.x-cam[0],dy=it.y-cam[1],dz=it.z-cam[2];float64 dist=std::sqrt(dx*dx+dy*dy+dz*dz);if(dist>gmax)continue;
  float64 py=it.y;if(it.bh>0)py+=it.bh*0.7;
  float64 sx=0,sy=0;if(!project(M,it.x,py,it.z,W,H,sx,sy)||sx<view_x-50||sx>view_x+W+50||sy<view_y-50||sy>view_y+H+50)continue;
  color ink=item_ink(cfg,it);drawn+=1;
  float64 top=sy-6.0,bottom=sy+6.0;bool boxed=false;
  if(gbox&&pick){
   float64 r=0.17;if(it.kind==ITEM_OBJECTIVE)r=0.24;Box b;
   if(it.corner.size()==24)b=corner_box(it.corner,it.x,it.y,it.z,M,cam,W,H);
   else b=world_box(-r,-0.04,-r,r,r*2.0-0.04,r,it.x,it.y,it.z,1,0,M,cam,W,H);
   if(b.ok){boxed=true;draw_box(b,gtype,ink,cfg.box_thickness);sx=b.x+b.w*0.5;top=b.y-2.0;bottom=b.y+b.h+2.0;}
  }
  if(gbox&&!pick&&it.corner.size()==24){
   Box b=corner_box(it.corner,it.x,it.y,it.z,M,cam,W,H);
   if(b.ok){boxed=true;draw_box(b,gtype,ink,cfg.box_thickness);sx=b.x+b.w*0.5;top=b.y-2.0;bottom=b.y+b.h+2.0;}
  }
  if(gbox&&!pick&&!boxed&&it.bh>0){
   Box b=world_box(-it.bw,0,it.bz0,it.bw,it.bh,it.bz1,it.x,it.y,it.z,it.yc,it.ys,M,cam,W,H);
   if(b.ok){boxed=true;draw_box(b,gtype,ink,cfg.box_thickness);sx=b.x+b.w*0.5;top=b.y-2.0;bottom=b.y+b.h+2.0;}
  }
  if(!boxed){render::draw_circle(vec2(sx,sy),4.0,color(4,10,18,190),1.0,true);render::draw_circle(vec2(sx,sy),2.6,ink,1.0,true);}
  if(font==0)continue;
  std::string text=it.name;if(it.count>1)text+=" x"+std::to_string(it.count);
  float64 px=cfg.text_px-2.0;
  if(gdist)draw_label(std::to_string(static_cast<int64>(dist+0.5))+"m",sx,bottom,color(200,210,220,230),px-1.0);
  if(!gnames)continue;
  vec2 sz=render::get_text_size(font,text,px);float64 lx=sx-sz.x*0.5,ly=top-sz.y;
  for(uint64 pass=0;pass<8;pass+=1){
   bool hit=false;
   for(uint64 u=0;u+3<used.size()&&!hit;u+=4)hit=lx<used[u]+used[u+2]&&lx+sz.x>used[u]&&ly<used[u+1]+used[u+3]&&ly+sz.y>used[u+1];
   if(!hit)break;ly-=sz.y+1.0;
  }
  used.push_back(lx);used.push_back(ly);used.push_back(sz.x);used.push_back(sz.y);
  draw_label(text,sx,ly,ink,px);
 }
 return drawn;
}
std::string fixed2(float64 v){if(v<0)v=0;int64 t=static_cast<int64>(v*100.0+0.5);std::string f=std::to_string(t%100);if(f.size()<2)f="0"+f;return std::to_string(t/100)+"."+f;}
void draw_tracers(const Settings& cfg,const std::vector<float64>& M,float64 W,float64 H,uint64 now){
 if(!cfg.tracer)return;
 std::vector<Trace> T=read_traces();uint64 keep=static_cast<uint64>(cfg.tracer_seconds*1000000.0);if(keep<1)return;
 for(uint64 i=0;i<T.size();i+=1){
  const Trace& t=T[i];if(now>=t.us+keep)continue;
  float64 left=static_cast<float64>(t.us+keep-now)/static_cast<float64>(keep),k=left<0.33?left/0.33:1.0;
  float64 ax=t.ax,ay=t.ay,az=t.az,bx=t.bx,by=t.by,bz=t.bz;
  float64 wa=M[3]*ax+M[7]*ay+M[11]*az+M[15],wb=M[3]*bx+M[7]*by+M[11]*bz+M[15];const float64 NEAR=0.05;
  if(wa<NEAR&&wb<NEAR)continue;
  bool end_seen=wb>=NEAR;
  if(wa<NEAR){float64 q=(NEAR-wa)/(wb-wa);ax+=(bx-ax)*q;ay+=(by-ay)*q;az+=(bz-az)*q;}
  if(wb<NEAR){float64 q=(NEAR-wb)/(wa-wb);bx+=(ax-bx)*q;by+=(ay-by)*q;bz+=(az-bz)*q;}
  float64 x0=0,y0=0,x1=0,y1=0;if(!project(M,ax,ay,az,W,H,x0,y0)||!project(M,bx,by,bz,W,H,x1,y1))continue;
  color c=cfg.tracer_color;if(t.enemy)c=cfg.tracer_hit_color;
  int64 full=c.a;c.a=static_cast<int64>(static_cast<float64>(c.a)*k);
  render::draw_line(vec2(x0,y0),vec2(x1,y1),c,cfg.tracer_thickness);
  if(t.hit&&end_seen)render::draw_circle(vec2(x1,y1),3.0,c,1.5,false);
  for(uint64 k=0;k+4<t.marks.size();k+=5){
   float64 mx=0,my=0;if(!project(M,t.marks[k],t.marks[k+1],t.marks[k+2],W,H,mx,my))continue;
   render::draw_circle(vec2(mx,my),3.0,c,1.5,false);
   if(!cfg.tracer_damage||t.marks[k+3]<0)continue;
   std::string d="-"+fixed2(t.marks[k+3]);if(t.marks[k+4]>0.5)d+=" KILL";
   draw_label(d,mx,my-cfg.text_px-6.0,c,cfg.text_px);
  }
 }
}
void draw_aim(const Settings& cfg,const std::vector<float64>& M,const std::vector<float64>& cam,float64 W,float64 H){
 if(!cfg.aim||M.size()!=16||cam.size()!=3)return;
 float64 p11=std::sqrt(M[1]*M[1]+M[5]*M[5]+M[9]*M[9]);
 if(cfg.aim_draw_fov&&p11>0){
  float64 r=H*0.5*std::tan((cfg.aim_silent?cfg.aim_silent_fov:cfg.aim_fov)*RAD)*p11;
  if(r>=3&&r<H*2)render::draw_circle(vec2(view_x+W*0.5,view_y+H*0.5),r,cfg.aim_fov_color,1.0,false);
 }
 if(!cfg.aim_draw_target)return;
 AimStatus a=read_aim_status();float64 sx=0,sy=0;
 if(!a.locked||!project(M,a.x,a.y,a.z,W,H,sx,sy))return;
 float64 dx=a.x-cam[0],dy=a.y-cam[1],dz=a.z-cam[2];float64 d=std::sqrt(dx*dx+dy*dy+dz*dz);
 float64 r=d>0.3?a.radius*p11*H*0.5/d:40.0;if(r<3)r=3;if(r>40)r=40;
 render::draw_circle(vec2(sx,sy),r,color(4,10,18,200),2.5,false);render::draw_circle(vec2(sx,sy),r,cfg.aim_target_color,1.5,false);
}
const float64 MAP_PER_METRE=4.0;
atomic_int64 map_open=atomic_int64(0),map_dots=atomic_int64(0);
void map_dot(float64 sx,float64 sy,float64 r,color ink){
 render::draw_circle(vec2(sx,sy),r+1.5,color(4,10,18,210),1.0,true);render::draw_circle(vec2(sx,sy),r,ink,1.0,true);
}
bool draw_map(const Shared& s,const Settings& cfg,float64 W,float64 H){
 map_open.store(0);
 uint64 fa=static_cast<uint64>(map_focus_at.load()),cam=static_cast<uint64>(map_cam.load()),icon=static_cast<uint64>(map_icon.load()),sa=static_cast<uint64>(map_scale_at.load()),me=static_cast<uint64>(local_agent.load());
 if(!cfg.map||fa==0||cam==0||icon==0||sa==0||me==0)return false;
 if(sx32(paint_mem.d(fa))!=MAP_FOCUS_STATE)return false;
 map_open.store(1);
 float64 zoom=paint_mem.f(sa,0);if(!(zoom>0.05&&zoom<100.0))return true;
 float64 ix=0,iy=0,iz=0;if(!transform_position(paint_mem,icon,ix,iy,iz))return true;
 std::vector<uint8> b;if(!paint_mem.read(me+oPosition,12,b))return true;
 float64 mx=f32_at(b,0,0),mz=f32_at(b,8,0),k=MAP_PER_METRE*zoom;
 std::vector<float64> M,cp;if(!game_view(paint_mem,cam,M,cp)||M.size()!=16)return true;
 float64 r=cfg.map_size;int64 dots=0;bool names=cfg.map_names&&k>=cfg.map_names_from;
 for(uint64 i=0;i<s.items.size();i+=1){
  const Item& it=s.items[i];bool show=false;
  if(it.kind==ITEM_CONTAINER)show=cfg.map_containers;else if(it.kind==ITEM_TERMINAL)show=cfg.map_terminals;else if(it.kind==ITEM_SPITTER)show=cfg.map_spitters;
  else if(it.kind==ITEM_PACK||it.kind==ITEM_CONSUMABLE||it.kind==ITEM_KEY||it.kind==ITEM_OBJECTIVE||it.kind==ITEM_ARTIFACT)show=cfg.map_items;
  if(!show)continue;
  float64 sx=0,sy=0;if(!project(M,ix+k*(it.x-mx),iy+k*(it.z-mz),iz,W,H,sx,sy))continue;
  if(sx<view_x-20||sy<view_y-20||sx>view_x+W+20||sy>view_y+H+20)continue;
  color ink=item_ink(cfg,it);float64 q=r*0.8;
  render::draw_rect_filled(vec2(sx-q-1.5,sy-q-1.5),vec2(q*2.0+3.0,q*2.0+3.0),color(4,10,18,210),0.0,0);render::draw_rect_filled(vec2(sx-q,sy-q),vec2(q*2.0,q*2.0),ink,0.0,0);
  dots+=1;
  if(names&&!it.name.empty()){std::string nm=it.name;if(it.count>1)nm+=" x"+std::to_string(it.count);draw_label(nm,sx,sy+q+2.0,ink,cfg.text_px-3);}
 }
 if(cfg.map_enemies){
  for(uint64 i=0;i<s.targets.size();i+=1){
   const Target& t=s.targets[i];if(t.kind!=KIND_ENEMY)continue;
   float64 x=t.x,y=t.y,z=t.z;game_position(paint_mem,t,x,y,z);
   float64 sx=0,sy=0;if(!project(M,ix+k*(x-mx),iy+k*(z-mz),iz,W,H,sx,sy))continue;
   if(sx<view_x-20||sy<view_y-20||sx>view_x+W+20||sy>view_y+H+20)continue;
   color ink=cfg.map_enemy_color;
   if(cfg.map_states){
    if(t.state==STATE_ASLEEP)ink=cfg.map_asleep_color;
    if(t.state==STATE_DETECTING)ink=color(255,214,92,245);
    if(t.state==STATE_SCOUT)ink=color(230,120,255,245);
    if(t.state==STATE_PATROL)ink=color(255,160,80,245);
   }
   map_dot(sx,sy,r,ink);dots+=1;
   if(names&&!t.name.empty())draw_label(t.name,sx,sy+r+2.0,ink,cfg.text_px-3);
  }
 }
 map_dots.store(dots);
 return true;
}
uint64 items_painted=0;
uint64 paint_frame(){
 Shared s=read_shared();Settings cfg=settings;items_painted=0;
 uint64 now_us=static_cast<uint64>(mono_us());std::map<uint64,int64> hid_ids;if(cfg.hidden)hid_ids=read_hidden();
 Strike strike;if(cfg.dmg_preview)strike=read_strike();
 if(!cfg.enabled||s.pid==0||s.view==0||(s.targets.empty()&&s.items.empty()))return 0;
 if(paint_mem.pid!=s.pid&&!paint_mem.open(s.pid))return 0;
 std::vector<float64> M,cam;if(!game_view(paint_mem,s.view,M,cam)||M.size()!=16)return 0;
 load_font();vec2 view=render::get_view_size();float64 W=view.x,H=view.y;if(W<16||H<16)return 0;
 view_x=0;view_y=0;if(s.win_w>=16&&s.win_h>=16){view_x=s.win_x;view_y=s.win_y;W=s.win_w;H=s.win_h;}
 uint64 drawn=0;
 if(draw_map(s,cfg,W,H))return static_cast<uint64>(map_dots.load());
 items_painted=paint_items(s,cfg,M,cam,W,H);
 draw_aim(cfg,M,cam,W,H);
 draw_tracers(cfg,M,W,H,now_us);
 for(uint64 i=0;i<s.targets.size();i+=1){
  const Target& t=s.targets[i];float64 x=0,y=0,z=0;
  if((t.kind==KIND_ENEMY&&!cfg.enemies)||(t.kind==KIND_TEAMMATE&&!cfg.teammates))continue;
  if(!game_position(paint_mem,t,x,y,z))continue;
  float64 hw=t.width*0.5;Box b;
  if(t.has_bounds)b=world_box(t.bx0,t.by0,t.bz0,t.bx1,t.by1,t.bz1,x,y,z,t.yc,t.ys,M,cam,W,H);
  else b=world_box(-hw,0,-hw,hw,t.height,hw,x,y,z,1,0,M,cam,W,H);
  if(!b.ok||b.dist>cfg.mob.max_distance)continue;
  drawn+=1;color ink=cfg.box_color;if(t.kind==KIND_TEAMMATE)ink=cfg.team_color;
  bool hid=cfg.hidden&&t.kind==KIND_ENEMY&&hid_ids.contains(t.id);if(hid)ink=cfg.hidden_color;
  if(cfg.mob.box)draw_box(b,cfg.mob.box_type,ink,cfg.box_thickness);
  if(cfg.dmg_preview&&strike.id!=0&&strike.id==t.id&&t.kind==KIND_ENEMY&&t.hp_max>0)draw_strike(b,t.hp,t.hp_max,strike,cfg.text_px);
  else if(cfg.health&&t.hp_max>0)draw_health(b,t.hp/t.hp_max);
  std::vector<float64> lp;bool bones=false;
  if(t.hier!=0&&(cfg.skeleton||cfg.head)&&b.dist<=cfg.skeleton_distance&&b.h>=12.0)bones=limb_positions(paint_mem,t,lp)&&limbs_near(lp,x,y,z);
  if(bones&&cfg.skeleton)draw_skeleton(t,lp,M,W,H,hid?cfg.hidden_color:cfg.skeleton_color);
  if(cfg.head&&t.weak_off.size()==t.weak.size()*3){
   float64 p11=std::sqrt(M[1]*M[1]+M[5]*M[5]+M[9]*M[9]);float64 r=b.dist>0.3?0.14*p11*H*0.5/b.dist:30.0;if(r<2.5)r=2.5;if(r>30)r=30;
   for(uint64 k=0;k<t.weak.size();k+=1){
    float64 wx=x+t.weak_off[k*3],wy=y+t.weak_off[k*3+1],wz=z+t.weak_off[k*3+2],hx=0,hy=0;
    uint64 h=static_cast<uint64>(t.weak[k])*3;if(bones&&h+2<lp.size()){wx=lp[h];wy=lp[h+1];wz=lp[h+2];}
    if(!project(M,wx,wy,wz,W,H,hx,hy))continue;
    render::draw_circle(vec2(hx,hy),r,color(4,10,18,170),3.0,false);render::draw_circle(vec2(hx,hy),r,cfg.weak_color,1.5,false);
    if(cfg.weak_text&&r>=4.0&&font!=0){
     std::string mt="x"+fixed1(t.weak_multi[k]);if(mt.size()>2&&mt.substr(mt.size()-2)==".0")mt=mt.substr(0,mt.size()-2);
     float64 px=cfg.text_px-3.0;vec2 sz=render::get_text_size(font,mt,px);
     render::draw_text(mt,vec2(hx+r+3.0,hy-sz.y*0.5),cfg.weak_color,font,1,color(0,0,0,220),1.0,px);
    }
   }
  }
  if(cfg.mob.names&&!t.name.empty()&&font!=0){vec2 sz=render::get_text_size(font,t.name,cfg.text_px);draw_label(t.name,b.x+b.w*0.5,b.y-sz.y-2,cfg.name_color,cfg.text_px);}
  std::string info="";color ic=color(200,210,220,230);
  if(cfg.mob.distance&&b.dist>=0)info=std::to_string(static_cast<int64>(b.dist+0.5))+"m";
  if(cfg.states&&t.state!=STATE_UNKNOWN){
   std::string st="Asleep";
   if(t.state==STATE_DETECTING){st="Detecting";ic=color(255,214,92,245);}
   if(t.state==STATE_AWAKE){st="Awake";ic=color(255,110,96,245);}
   if(t.state==STATE_SCOUT){st="Scout";ic=color(230,120,255,245);}
   if(t.state==STATE_PATROL){st="Patrol";ic=color(255,160,80,245);}
   if(!info.empty())info+="  ";
   info+=st;
  }
  if(!info.empty())draw_label(info,b.x+b.w*0.5,b.y+b.h+2,ic,cfg.text_px-2);
 }
 return drawn;
}
uint64 paint_prev_us=0,paint_took_us=0,paint_note_us=0;
void paint_callback(int64 data){
 if(loaded.load()==0)return;
 uint64 begin=static_cast<uint64>(mono_us());
 if(paint_prev_us!=0&&begin>paint_prev_us+400000&&begin>paint_note_us+2000000){paint_note_us=begin;log_later("overlay stood still for "+ms_text(begin-paint_prev_us)+"; its last frame took "+ms_text(paint_took_us)+" | "+beat_text(begin));}
 paint_prev_us=begin;beat_paint.store(static_cast<int64>(begin));
 try{poll_toggle_key();}catch(...){}
 uint64 drawn=0;
 try{drawn=paint_frame();}catch(...){paint_mem.close();}
 uint64 end=static_cast<uint64>(mono_us());paint_took_us=end>=begin?end-begin:0;
 {lock_guard g=lock_guard(gate);shared.drawn=drawn;shared.items_drawn=items_painted;shared.paint_us=end>=begin?end-begin:0;}
 if(end>=begin&&end-begin<16000)sleep_us(16000-(end-begin));
}
std::string trim_ws(std::string s){
 while(s.size()>0&&(s[0]==' '||s[0]=='\t'||s[0]=='\r'))s=s.substr(1);
 while(s.size()>0&&(s[s.size()-1]==' '||s[s.size()-1]=='\t'||s[s.size()-1]=='\r'))s=s.substr(0,s.size()-1);return s;
}
int64 to_int(const std::string& s,int64 fallback){
 if(s.empty())return fallback;int64 v=0;
 for(uint64 i=0;i<s.size();i+=1){char c=s[i];if(c<'0'||c>'9')return fallback;v=v*10+static_cast<int64>(c-'0');if(v>100000000)return fallback;}
 return v;
}
float64 to_float(const std::string& s,float64 fallback){
 uint64 dot=s.find(".");if(dot==std::string::npos){int64 v=to_int(s,-1);return v<0?fallback:static_cast<float64>(v);}
 int64 whole=to_int(s.substr(0,dot),-1);std::string frac=s.substr(dot+1);if(whole<0)return fallback;
 float64 v=static_cast<float64>(whole),scale=0.1;
 for(uint64 i=0;i<frac.size()&&i<6;i+=1){char c=frac[i];if(c<'0'||c>'9')return fallback;v+=scale*static_cast<float64>(c-'0');scale*=0.1;}
 return v;
}
float64 clamp(float64 v,float64 lo,float64 hi){return v<lo?lo:(v>hi?hi:v);}
std::string fixed1(float64 v){if(v<0)v=0;int64 t=static_cast<int64>(v*10.0+0.5);return std::to_string(t/10)+"."+std::to_string(t%10);}
std::string flag(bool v){return v?"1":"0";}
std::string color_text(color c){
 return std::to_string(static_cast<uint64>(c.r))+","+std::to_string(static_cast<uint64>(c.g))+","+std::to_string(static_cast<uint64>(c.b))+","+std::to_string(static_cast<uint64>(c.a));
}
bool to_color(const std::string& s,color& out){
 std::vector<int64> parts;uint64 start=0;
 while(start<=s.size()){uint64 end=s.find(",",start);if(end==std::string::npos)end=s.size();int64 v=to_int(trim_ws(s.substr(start,end-start)),-1);if(v<0||v>255)return false;parts.push_back(v);start=end+1;}
 if(parts.size()!=4)return false;
 out=color(static_cast<uint8>(parts[0]),static_cast<uint8>(parts[1]),static_cast<uint8>(parts[2]),static_cast<uint8>(parts[3]));return true;
}
std::string group_text(const std::string& p,const Group& g){
 return "\n"+p+"_box="+flag(g.box)+"\n"+p+"_box_type="+std::to_string(g.box_type)+"\n"+p+"_names="+flag(g.names)+
        "\n"+p+"_distance="+flag(g.distance)+"\n"+p+"_max_distance="+fixed1(g.max_distance);
}
bool load_group_key(const std::string& k,const std::string& v,const std::string& p,Group& g){
 if(k==p+"_box")g.box=to_int(v,1)!=0;
 else if(k==p+"_box_type"){int64 n=to_int(v,0);g.box_type=n>=0&&n<BOX_STYLES?n:0;}
 else if(k==p+"_names")g.names=to_int(v,1)!=0;
 else if(k==p+"_distance")g.distance=to_int(v,1)!=0;
 else if(k==p+"_max_distance")g.max_distance=clamp(to_float(v,g.max_distance),5.0,1000.0);
 else return false;
 return true;
}
std::string settings_text(const Settings& s){
 return "# "+NAME+" settings. The script writes this file when you change a setting.\n"
  "enabled="+flag(s.enabled)+"\ntoggle_key="+std::to_string(s.toggle_key)+
  "\nenemies="+flag(s.enemies)+"\nteammates="+flag(s.teammates)+"\nhealth="+flag(s.health)+"\nhead="+flag(s.head)+
  group_text("mob",s.mob)+group_text("item",s.item)+group_text("world",s.world)+aim_settings_text(s)+
  "\ntext_px="+fixed1(s.text_px)+"\nbox_thickness="+fixed1(s.box_thickness)+
  "\nitem_hide_empty="+flag(s.item_hide_empty)+"\nitem_contents="+flag(s.item_contents)+"\nitem_locks="+flag(s.item_locks)+"\nitem_zones="+flag(s.item_zones)+"\nitem_bulkheads="+flag(s.item_bulkheads)+"\nmap="+flag(s.map)+"\nmap_enemies="+flag(s.map_enemies)+"\nmap_states="+flag(s.map_states)+"\nmap_items="+flag(s.map_items)+"\nmap_containers="+flag(s.map_containers)+"\nmap_terminals="+flag(s.map_terminals)+"\nmap_names="+flag(s.map_names)+"\nmap_size="+fixed1(s.map_size)+"\nmap_names_from="+fixed1(s.map_names_from)+"\nmap_enemy_color="+color_text(s.map_enemy_color)+"\nmap_asleep_color="+color_text(s.map_asleep_color)+"\nmelee_aim="+flag(s.melee_aim)+"\nmelee_aim_fov="+fixed1(s.melee_aim_fov)+"\nmelee_aim_extra="+fixed1(s.melee_aim_extra)+"\nmelee_aim_part="+std::to_string(s.melee_aim_part)+"\nwatermark="+flag(s.watermark)+"\ndmg_preview="+flag(s.dmg_preview)+"\nmelee_release="+flag(s.melee_release)+"\nmelee_release_weak="+flag(s.melee_release_weak)+"\nmelee_release_kill="+flag(s.melee_release_kill)+"\nmelee_release_at="+fixed1(s.melee_release_at)+"\nno_fog="+flag(s.no_fog)+"\nauto_hack="+flag(s.auto_hack)+"\ntracer="+flag(s.tracer)+"\ntracer_seconds="+fixed1(s.tracer_seconds)+"\ntracer_thickness="+fixed1(s.tracer_thickness)+"\ntracer_color="+color_text(s.tracer_color)+"\ntracer_hit_color="+color_text(s.tracer_hit_color)+"\ntracer_damage="+flag(s.tracer_damage)+"\nhidden="+flag(s.hidden)+"\nhidden_color="+color_text(s.hidden_color)+"\nbox_color="+color_text(s.box_color)+"\nteam_color="+color_text(s.team_color)+"\nname_color="+color_text(s.name_color)+
  "\nskeleton="+flag(s.skeleton)+"\nskeleton_distance="+fixed1(s.skeleton_distance)+"\nskeleton_color="+color_text(s.skeleton_color)+
  "\nitem_packs="+flag(s.item_packs)+"\nitem_consumables="+flag(s.item_consumables)+"\nitem_keys="+flag(s.item_keys)+
  "\nitem_objective="+flag(s.item_objective)+"\nitem_artifacts="+flag(s.item_artifacts)+"\nitem_containers="+flag(s.item_containers)+
  "\nstates="+flag(s.states)+"\nitem_terminals="+flag(s.item_terminals)+"\nterminal_color="+color_text(s.terminal_color)+"\nitem_doors="+flag(s.item_doors)+"\nweak_text="+flag(s.weak_text)+"\nweak_color="+color_text(s.weak_color)+"\nitem_scans="+flag(s.item_scans)+
  "\nitem_spitters="+flag(s.item_spitters)+"\nmap_spitters="+flag(s.map_spitters)+"\nspitter_color="+color_text(s.spitter_color)+"\ndoor_color="+color_text(s.door_color)+"\nscan_color="+color_text(s.scan_color)+
  "\npack_color="+color_text(s.pack_color)+"\nconsumable_color="+color_text(s.consumable_color)+"\nkey_color="+color_text(s.key_color)+
  "\nobjective_color="+color_text(s.objective_color)+"\nartifact_color="+color_text(s.artifact_color)+"\nartifact_bold_color="+color_text(s.artifact_bold_color)+"\nartifact_aggr_color="+color_text(s.artifact_aggr_color)+"\ncontainer_color="+color_text(s.container_color)+
  "\ntheme="+std::to_string(s.theme)+"\n";
}
bool load_esp_key(const std::string& k,const std::string& v,Settings& s){
 if(k=="enabled")s.enabled=to_int(v,1)!=0;
 else if(k=="toggle_key"){int64 n=to_int(v,0);s.toggle_key=n>=0&&n<256?n:0;}
 else if(k=="enemies")s.enemies=to_int(v,1)!=0;
 else if(k=="teammates")s.teammates=to_int(v,1)!=0;
 else if(k=="health")s.health=to_int(v,1)!=0;
 else if(k=="head")s.head=to_int(v,1)!=0;
 else if(k=="box")s.mob.box=to_int(v,1)!=0;
 else if(k=="box_type"){int64 n=to_int(v,0);n=n>=0&&n<BOX_STYLES?n:0;s.mob.box_type=n;s.item.box_type=n;s.world.box_type=n;}
 else if(k=="names")s.mob.names=to_int(v,1)!=0;
 else if(k=="distance")s.mob.distance=to_int(v,1)!=0;
 else if(k=="max_distance")s.mob.max_distance=clamp(to_float(v,s.mob.max_distance),10.0,1000.0);
 else if(k=="text_px")s.text_px=clamp(to_float(v,s.text_px),12.0,28.0);
 else if(k=="box_thickness")s.box_thickness=clamp(to_float(v,s.box_thickness),1.0,4.0);
 else if(k=="box_color")to_color(v,s.box_color);
 else if(k=="hidden")s.hidden=to_int(v,1)!=0;
 else if(k=="tracer")s.tracer=to_int(v,1)!=0;
 else if(k=="tracer_seconds")s.tracer_seconds=clamp(to_float(v,s.tracer_seconds),0.2,15.0);
 else if(k=="tracer_thickness")s.tracer_thickness=clamp(to_float(v,s.tracer_thickness),1.0,5.0);
 else if(k=="tracer_color")to_color(v,s.tracer_color);
 else if(k=="tracer_hit_color")to_color(v,s.tracer_hit_color);
 else if(k=="tracer_damage")s.tracer_damage=to_int(v,1)!=0;
 else if(k=="item_hide_empty")s.item_hide_empty=to_int(v,1)!=0;
 else if(k=="item_contents")s.item_contents=to_int(v,1)!=0;
 else if(k=="item_locks")s.item_locks=to_int(v,1)!=0;
 else if(k=="item_zones")s.item_zones=to_int(v,1)!=0;
 else if(k=="item_bulkheads")s.item_bulkheads=to_int(v,1)!=0;
 else if(k=="hidden_color")to_color(v,s.hidden_color);
 else if(k=="name_color")to_color(v,s.name_color);
 else if(k=="team_color")to_color(v,s.team_color);
 else if(k=="skeleton")s.skeleton=to_int(v,1)!=0;
 else if(k=="skeleton_distance")s.skeleton_distance=clamp(to_float(v,s.skeleton_distance),5.0,300.0);
 else if(k=="skeleton_color")to_color(v,s.skeleton_color);
 else if(k=="theme"){int64 n=to_int(v,0);s.theme=n>=0&&n<8?n:0;}
 else return false;
 return true;
}
bool load_world_key(const std::string& k,const std::string& v,Settings& s){
 if(k=="item_doors")s.item_doors=to_int(v,1)!=0;
 else if(k=="weak_text")s.weak_text=to_int(v,1)!=0;
 else if(k=="weak_color")to_color(v,s.weak_color);
 else if(k=="item_boxes"){s.item.box=to_int(v,1)!=0;s.world.box=s.item.box;}
 else if(k=="item_scans")s.item_scans=to_int(v,1)!=0;
 else if(k=="door_color")to_color(v,s.door_color);
 else if(k=="scan_color")to_color(v,s.scan_color);
 else if(k=="spitter_color")to_color(v,s.spitter_color);
 else if(k=="item_spitters")s.item_spitters=to_int(v,1)!=0;
 else if(k=="map_spitters")s.map_spitters=to_int(v,1)!=0;
 else return false;
 return true;
}
bool load_item_key(const std::string& k,const std::string& v,Settings& s){
 if(load_world_key(k,v,s))return true;
 if(k=="items"){}
 else if(k=="item_packs")s.item_packs=to_int(v,1)!=0;
 else if(k=="item_consumables")s.item_consumables=to_int(v,1)!=0;
 else if(k=="item_keys")s.item_keys=to_int(v,1)!=0;
 else if(k=="item_objective")s.item_objective=to_int(v,1)!=0;
 else if(k=="item_artifacts")s.item_artifacts=to_int(v,1)!=0;
 else if(k=="item_containers")s.item_containers=to_int(v,1)!=0;
 else if(k=="item_meters"){s.item.distance=to_int(v,1)!=0;s.world.distance=s.item.distance;}
 else if(k=="states")s.states=to_int(v,1)!=0;
 else if(k=="item_terminals")s.item_terminals=to_int(v,1)!=0;
 else if(k=="terminal_color")to_color(v,s.terminal_color);
 else if(k=="pack_color")to_color(v,s.pack_color);
 else if(k=="consumable_color")to_color(v,s.consumable_color);
 else if(k=="key_color")to_color(v,s.key_color);
 else if(k=="objective_color")to_color(v,s.objective_color);
 else if(k=="artifact_color")to_color(v,s.artifact_color);
 else if(k=="artifact_bold_color")to_color(v,s.artifact_bold_color);
 else if(k=="artifact_aggr_color")to_color(v,s.artifact_aggr_color);
 else if(k=="container_color")to_color(v,s.container_color);
 else return false;
 return true;
}
std::string aim_settings_text(const Settings& s){
 std::string nl="";nl.push_back(static_cast<char>(10));
 return nl+"aim="+flag(s.aim)+nl+"aim_silent="+flag(s.aim_silent)+nl+"aim_silent_fov="+fixed1(s.aim_silent_fov)+nl+"aim_silent_lead="+flag(s.aim_silent_lead)+nl+"aim_key="+std::to_string(s.aim_key)+nl+"aim_key_mode="+std::to_string(s.aim_key_mode)+
  nl+"aim_part="+std::to_string(s.aim_part)+nl+"aim_priority="+std::to_string(s.aim_priority)+
  nl+"aim_sticky="+flag(s.aim_sticky)+nl+"aim_visible="+flag(s.aim_visible)+nl+"aim_exposed="+flag(s.aim_exposed)+
  nl+"aim_fov="+fixed1(s.aim_fov)+nl+"aim_smooth="+fixed1(s.aim_smooth)+nl+"aim_distance="+fixed1(s.aim_distance)+
  nl+"aim_reaction="+fixed1(s.aim_reaction)+nl+"aim_switch="+fixed1(s.aim_switch)+
  nl+"aim_draw_fov="+flag(s.aim_draw_fov)+nl+"aim_draw_target="+flag(s.aim_draw_target)+
  nl+"aim_fov_color="+color_text(s.aim_fov_color)+nl+"aim_target_color="+color_text(s.aim_target_color)+
  nl+"aim_cal_yaw="+std::to_string(s.aim_cal_yaw)+nl+"aim_cal_pitch="+std::to_string(s.aim_cal_pitch)+
  nl+"rcs="+flag(s.rcs)+nl+"rcs_vertical="+fixed1(s.rcs_vertical)+nl+"rcs_horizontal="+fixed1(s.rcs_horizontal)+
  nl+"rcs_smooth="+fixed1(s.rcs_smooth)+nl+"rcs_random="+fixed1(s.rcs_random)+nl+"rcs_start_after="+std::to_string(s.rcs_start_after);
}
int64 to_signed(const std::string& v,int64 most){
 bool neg=v.size()>0&&v.substr(0,1)=="-";int64 n=0;
 if(neg)n=to_int(v.substr(1),0);else n=to_int(v,0);
 if(n<0||n>most)return 0;
 return neg?-n:n;
}
bool load_rcs_key(const std::string& k,const std::string& v,Settings& s){
 if(k=="rcs")s.rcs=to_int(v,0)!=0;
 else if(k=="rcs_vertical")s.rcs_vertical=clamp(to_float(v,s.rcs_vertical),0.0,200.0);
 else if(k=="rcs_horizontal")s.rcs_horizontal=clamp(to_float(v,s.rcs_horizontal),0.0,200.0);
 else if(k=="rcs_smooth")s.rcs_smooth=clamp(to_float(v,s.rcs_smooth),1.0,20.0);
 else if(k=="rcs_random")s.rcs_random=clamp(to_float(v,s.rcs_random),0.0,50.0);
 else if(k=="rcs_start_after"){int64 n=to_int(v,0);s.rcs_start_after=n>=0&&n<=10?n:0;}
 else return false;
 return true;
}
bool load_aim_key(const std::string& k,const std::string& v,Settings& s){
 if(k=="aim")s.aim=to_int(v,0)!=0;
 else if(k=="aim_silent")s.aim_silent=to_int(v,0)!=0;
 else if(k=="aim_silent_lead")s.aim_silent_lead=to_int(v,1)!=0;
 else if(k=="aim_silent_fov")s.aim_silent_fov=clamp(to_float(v,s.aim_silent_fov),1.0,80.0);
 else if(k=="aim_key"){int64 n=to_int(v,0);s.aim_key=n>=0&&n<256?n:0;}
 else if(k=="aim_key_mode"){int64 n=to_int(v,0);s.aim_key_mode=n==1?1:0;}
 else if(k=="aim_part"){int64 n=to_int(v,0);s.aim_part=n>=0&&n<=2?n:0;}
 else if(k=="aim_priority"){int64 n=to_int(v,0);s.aim_priority=n>=0&&n<=2?n:0;}
 else if(k=="aim_sticky")s.aim_sticky=to_int(v,0)!=0;
 else if(k=="aim_visible")s.aim_visible=to_int(v,1)!=0;
 else if(k=="aim_exposed")s.aim_exposed=to_int(v,1)!=0;
 else if(k=="aim_fov")s.aim_fov=clamp(to_float(v,s.aim_fov),1.0,60.0);
 else if(k=="aim_smooth")s.aim_smooth=clamp(to_float(v,s.aim_smooth),1.0,20.0);
 else if(k=="aim_distance")s.aim_distance=clamp(to_float(v,s.aim_distance),10.0,1000.0);
 else if(k=="aim_reaction")s.aim_reaction=clamp(to_float(v,s.aim_reaction),0.0,500.0);
 else if(k=="aim_switch")s.aim_switch=clamp(to_float(v,s.aim_switch),0.0,1000.0);
 else if(k=="aim_draw_fov")s.aim_draw_fov=to_int(v,1)!=0;
 else if(k=="aim_draw_target")s.aim_draw_target=to_int(v,1)!=0;
 else if(k=="aim_fov_color")to_color(v,s.aim_fov_color);
 else if(k=="aim_target_color")to_color(v,s.aim_target_color);
 else if(k=="aim_cal_yaw")s.aim_cal_yaw=to_signed(v,2000000);
 else if(k=="aim_cal_pitch")s.aim_cal_pitch=to_signed(v,2000000);
 else return false;
 return true;
}
std::string saved_text="";
bool load_map_key(const std::string& k,const std::string& v,Settings& s){
 if(k=="map")s.map=to_int(v,1)!=0;
 else if(k=="auto_hack")s.auto_hack=to_int(v,0)!=0;
 else if(k=="watermark")s.watermark=to_int(v,0)!=0;
 else if(k=="dmg_preview")s.dmg_preview=to_int(v,1)!=0;
 else if(k=="melee_aim")s.melee_aim=to_int(v,0)!=0;
 else if(k=="melee_aim_fov")s.melee_aim_fov=to_float(v,35.0);
 else if(k=="melee_aim_extra")s.melee_aim_extra=to_float(v,1.5);
 else if(k=="melee_aim_part"){s.melee_aim_part=to_int(v,0);if(s.melee_aim_part<0||s.melee_aim_part>2)s.melee_aim_part=0;}
 else if(k=="melee_release")s.melee_release=to_int(v,0)!=0;
 else if(k=="melee_release_weak")s.melee_release_weak=to_int(v,0)!=0;
 else if(k=="melee_release_kill")s.melee_release_kill=to_int(v,0)!=0;
 else if(k=="melee_release_at")s.melee_release_at=to_float(v,100.0);
 else if(k=="no_fog")s.no_fog=to_int(v,0)!=0;
 else if(k=="map_enemies")s.map_enemies=to_int(v,1)!=0;
 else if(k=="map_states")s.map_states=to_int(v,1)!=0;
 else if(k=="map_items")s.map_items=to_int(v,1)!=0;
 else if(k=="map_containers")s.map_containers=to_int(v,0)!=0;
 else if(k=="map_terminals")s.map_terminals=to_int(v,1)!=0;
 else if(k=="map_names")s.map_names=to_int(v,1)!=0;
 else if(k=="map_size")s.map_size=clamp(to_float(v,s.map_size),2.0,12.0);
 else if(k=="map_names_from")s.map_names_from=clamp(to_float(v,s.map_names_from),1.0,40.0);
 else if(k=="map_enemy_color")to_color(v,s.map_enemy_color);
 else if(k=="map_asleep_color")to_color(v,s.map_asleep_color);
 else return false;
 return true;
}
Settings parse_settings(const std::string& text){
 Settings s=default_settings();uint64 start=0;
 while(start<text.size()){
  uint64 end=text.find("\n",start);if(end==std::string::npos)end=text.size();std::string line=trim_ws(text.substr(start,end-start));start=end+1;
  if(line.empty()||line[0]=='#')continue;uint64 eq=line.find("=");if(eq==std::string::npos)continue;
  std::string k=trim_ws(line.substr(0,eq)),v=trim_ws(line.substr(eq+1));
  if(load_esp_key(k,v,s))continue;
  if(load_map_key(k,v,s))continue;
  if(load_aim_key(k,v,s))continue;
  if(load_rcs_key(k,v,s))continue;
  if(load_group_key(k,v,"mob",s.mob)||load_group_key(k,v,"item",s.item)||load_group_key(k,v,"world",s.world))continue;
  if(load_item_key(k,v,s))continue;
 }
 return s;
}
void load_settings(){
 std::string text="";try{text=std::filesystem::file_read(SETTINGS_FILE);}catch(...){text="";}
 Settings s=parse_settings(text);
 settings=s;saved_text=text.empty()?"":settings_text(s);
}
bool settings_to_clipboard(){return copy_to_clipboard(settings_text(settings));}
bool settings_from_clipboard(){
 std::string text=copy_from_clipboard();
 if(text.size()<40||text.size()>60000||text.find("box_thickness=")==std::string::npos)return false;
 Settings s=parse_settings(text);settings=s;return true;
}
bool write_file(const std::string& path,const std::string& text){
 std::string temp=path+"."+std::to_string(static_cast<uint64>(mono_us()))+".tmp";
 try{return std::filesystem::file_write(temp,text)&&std::filesystem::file_read(temp)==text&&std::filesystem::rename(temp,path);}catch(...){return false;}
}
}
namespace gtfo_ui {
int64 scan_routine=-1,paint_routine=-1,aim_routine=-1,world_routine=-1,rcs_routine=-1,trace_routine=-1;
void stop_routines(){
 if(scan_routine!=-1)unregister_routine(scan_routine);if(paint_routine!=-1)unregister_routine(paint_routine);if(aim_routine!=-1)unregister_routine(aim_routine);if(world_routine!=-1)unregister_routine(world_routine);if(rcs_routine!=-1)unregister_routine(rcs_routine);if(trace_routine!=-1)unregister_routine(trace_routine);
 trace_routine=-1;scan_routine=-1;paint_routine=-1;aim_routine=-1;world_routine=-1;rcs_routine=-1;
}
std::string pending_text="";uint64 pending_since=0,seen_pid=0;std::string seen_problem="";
bool save_told=false;
void autosave(){
 std::string text=gtfo::settings_text(gtfo::settings);uint64 now=static_cast<uint64>(mono_us());
 if(text==gtfo::saved_text){pending_text="";return;}
 if(text!=pending_text){pending_text=text;pending_since=now;return;}
 if(now<pending_since+800000)return;
 if(!gtfo::write_file(gtfo::SETTINGS_FILE,text)&&!save_told){save_told=true;eui::notify(eui::NOTE_WARNING,"Settings are not kept","They could not be saved here; everything else works.",6.0);}
 gtfo::saved_text=text;pending_text="";
}
std::string ms(uint64 us){return gtfo::fixed1(static_cast<float64>(us)/1000.0)+" ms";}
int64 tab_home=0,tab_mon=0,tab_item=0,tab_world=0,tab_map=0,tab_gen=0,tab_aim=0,tab_rcs=0,tab_melee=0,tab_misc=0,tab_status=0;
std::vector<float64> frame_ms,scan_ms;
const std::string RESET_TITLE="Reset all settings?";
color good(){return eui::note_color(eui::NOTE_SUCCESS);}
color warn(){return eui::note_color(eui::NOTE_WARNING);}
color bad(){return eui::note_color(eui::NOTE_ERROR);}
color plain(){return eui::theme.text;}
color quiet(){return eui::theme.text_muted;}
bool stats_begin(const std::string& id){
 std::vector<std::string> cols={"Item","Value"};std::vector<float64> w={0.34,0.66};
 return eui::begin_table(id,cols,w);
}
void stat(const std::string& k,const std::string& v,color c){eui::table_row();eui::table_cell(k,quiet());eui::table_cell(v,c);}
void stat(const std::string& k,const std::string& v){stat(k,v,plain());}
void keep(std::vector<float64>& h,float64 v){
 if(h.size()<120){h.push_back(v);return;}
 for(uint64 i=1;i<h.size();i+=1)h[i-1]=h[i];
 h[h.size()-1]=v;
}
void box_rows(const std::string& id,gtfo::Group& g,const std::string& note){
 eui::group("Box");
 eui::row("Box",note);eui::toggle("##box"+id,g.box);
 eui::begin_disabled(!g.box);
 eui::row("Box style","");
 std::vector<std::string> styles={"2D","Corners","3D"};eui::segmented("##boxtype"+id,styles,g.box_type);
 eui::end_disabled();
}
void label_rows(const std::string& id,gtfo::Group& g,float64 far){
 eui::group("Labels");
 eui::checkbox("Name##names"+id,g.names);
 eui::checkbox("Distance##distance"+id,g.distance);
 eui::row("Max distance","Metres");eui::slider_float("##maxdist"+id,g.max_distance,5.0,far,0);
}
std::string melee_state_text(int64 ks){
 std::string kt="Off";
 if(ks==1)kt="No weapon in hand";if(ks==2)kt="Melee weapon: ready";if(ks==3)kt="Melee weapon: charging";if(ks==4)kt="Melee weapon: released";if(ks==5)kt="Paused: the game is not in front";if(ks==6)kt="Gun in hand";
 return kt;
}
std::string hack_state_text(int64 hs){
 std::string ht="Off";
 if(hs==1)ht="Waiting: the hacking tool is not in your hand";
 if(hs==2)ht="Tool in hand: waiting for the game to run";
 if(hs==3)ht="Watching round "+std::to_string(gtfo::hack_level.load()+1);
 if(hs==4)ht="Paused: the game is not in front";
 if(hs==5)ht="Done";
 return ht;
}
void page_home(){
 gtfo::Shared sh=gtfo::read_shared();gtfo::Settings& s=gtfo::settings;
 std::vector<std::string> tabs={"Features","Session"},icons={"toggle-right","activity"};
 eui::pill_tabs("##home",tabs,icons,tab_home);
 if(tab_home==0){
  eui::column(0.0,0.5);
  eui::group("Visuals");
  eui::row("ESP","");eui::toggle("##henabled",s.enabled);
  eui::row("Map ESP","");eui::toggle("##hmap",s.map);
  eui::row("Damage preview","");eui::toggle("##hdmg",s.dmg_preview);
  eui::row("Bullet tracers","");eui::toggle("##htracer",s.tracer);
  eui::row("No fog","");eui::toggle("##hfog",s.no_fog);
  eui::column(0.5,1.0);
  eui::group("Assists");
  eui::row("Aimbot","");eui::toggle("##haim",s.aim);
  eui::row("Recoil control","");eui::toggle("##hrcs",s.rcs);
  eui::row("Melee auto release","");eui::toggle("##hmrel",s.melee_release);
  eui::row("Melee aim assist","");eui::toggle("##hmaim",s.melee_aim);
  eui::row("Auto hack","");eui::toggle("##hhack",s.auto_hack);
  eui::end_columns();
  eui::separator();
  eui::caption("Assists move or click the mouse: single player / private lobbies. Each feature's options are on its own page.");
 }
 else{
  if(sh.pid==0){eui::spinner(20.0);eui::same_line(10.0);eui::label_muted("Waiting for "+gtfo::TARGET);}
  eui::group("Game");
  if(stats_begin("##homegame")){
   if(sh.pid!=0)stat("Process",gtfo::TARGET+"  |  PID "+std::to_string(sh.pid),good());
   else stat("Process","Not running",warn());
   if(sh.problem)stat("State",sh.status,bad());else stat("State",sh.status);
   stat("Enemies",std::to_string(sh.enemies)+" in the level, "+std::to_string(sh.drawn)+" drawn");
   stat("Teammates",std::to_string(sh.teammates));
   stat("Items",std::to_string(sh.pickups)+" pickups, "+std::to_string(sh.boxes)+" unopened boxes");
   eui::end_table();
  }
  eui::group("Features");
  if(stats_begin("##homefeat")){
   gtfo::AimStatus a=gtfo::read_aim_status();gtfo::RcsStatus r=gtfo::read_rcs_status();
   stat("Aimbot",a.state);
   stat("Recoil control",r.state);
   stat("Melee",melee_state_text(gtfo::strike_state.load()));
   stat("Auto hack",hack_state_text(gtfo::hack_state.load()));
   stat("Visibility check",gtfo::read_world_note());
   eui::end_table();
  }
 }
}
void page_monsters(){
 gtfo::Settings& s=gtfo::settings;
 std::vector<std::string> tabs={"General","Style","Colors"},icons={"eye","shapes","palette"};
 eui::pill_tabs("##mon",tabs,icons,tab_mon);
 if(tab_mon==0){
  eui::group("Targets");
  eui::row("Enemies","");eui::toggle("##enemies",s.enemies);
  eui::row("Teammates","");eui::toggle("##teammates",s.teammates);
  eui::group("Info");
  eui::checkbox("Health bar##health",s.health);
  eui::checkbox("State (asleep, detecting, awake, scout)##states",s.states);
  label_rows("mob",s.mob,1000.0);
 }
 else if(tab_mon==1){
  box_rows("mob",s.mob,"Around the limbs");
  eui::group("Skeleton");
  eui::row("Skeleton","Enemies only");eui::toggle("##skeleton",s.skeleton);
  eui::begin_disabled(!s.skeleton);
  eui::row("Max distance","Metres");eui::slider_float("##skeldist",s.skeleton_distance,5.0,300.0,0);
  eui::end_disabled();
  eui::group("Weak spots");
  eui::row("Weak spots","A ring on each limb that takes extra damage");eui::toggle("##head",s.head);
  eui::begin_disabled(!s.head);
  eui::checkbox("Show the damage multiplier##weaktext",s.weak_text);
  eui::end_disabled();
 }
 else{
  if(eui::header("ESP colors",true)){
   eui::row("Enemies","");eui::color_edit("##boxcolor",s.box_color,false);
   eui::row("Teammates","");eui::color_edit("##teamcolor",s.team_color,false);
   eui::row("Skeleton","");eui::color_edit("##skelcolor",s.skeleton_color,false);
   eui::row("Weak spots","");eui::color_edit("##cweak",s.weak_color,false);
   eui::row("Name text","");eui::color_edit("##namecolor",s.name_color,false);
  }
  if(eui::header("Visibility",true)){
   eui::row("Occluded color","Enemies behind walls get their own color");eui::toggle("##hidden",s.hidden);
   eui::begin_disabled(!s.hidden);
   eui::row("Color",gtfo::read_world_note());eui::color_edit("##hiddencolor",s.hidden_color,false);
   eui::end_disabled();
  }
 }
}
void page_items(){
 gtfo::Settings& s=gtfo::settings;
 std::vector<std::string> tabs={"General","Style","Colors"},icons={"eye","shapes","palette"};
 eui::pill_tabs("##item",tabs,icons,tab_item);
 if(tab_item==0){
  eui::group("Filter");
  if(eui::small_button("All##itemall",eui::BTN_SECONDARY)){s.item_packs=true;s.item_consumables=true;s.item_keys=true;s.item_objective=true;s.item_artifacts=true;}
  eui::same_line(6.0);
  if(eui::small_button("None##itemnone",eui::BTN_GHOST)){s.item_packs=false;s.item_consumables=false;s.item_keys=false;s.item_objective=false;s.item_artifacts=false;}
  eui::row("Resource packs","Medi, ammo, tool, disinfection; with the uses left");eui::toggle("##ipacks",s.item_packs);
  eui::row("Consumables","Glow sticks, lock melters, mines...");eui::toggle("##icons",s.item_consumables);
  eui::row("Keys","Keycards, bulkhead keys");eui::toggle("##ikeys",s.item_keys);
  eui::row("Objective items","Cells, IDs, data and other carry items");eui::toggle("##iobj",s.item_objective);
  eui::row("Artifacts","With their grade");eui::toggle("##iart",s.item_artifacts);
 }
 else if(tab_item==1){
  box_rows("item",s.item,"The pickup's own size");
  label_rows("item",s.item,300.0);
 }
 else{
  if(eui::header("Items",true)){
   eui::row("Resource packs","");eui::color_edit("##cpack",s.pack_color,false);
   eui::row("Consumables","");eui::color_edit("##ccons",s.consumable_color,false);
   eui::row("Keys","");eui::color_edit("##ckey",s.key_color,false);
   eui::row("Objective items","");eui::color_edit("##cobj",s.objective_color,false);
  }
  if(eui::header("Artifacts",true)){
   eui::row("Muted","Also used when the grade is unknown");eui::color_edit("##cart",s.artifact_color,false);
   eui::row("Bold","");eui::color_edit("##cartbold",s.artifact_bold_color,false);
   eui::row("Aggressive","");eui::color_edit("##cartaggr",s.artifact_aggr_color,false);
  }
 }
}
void page_world(){
 gtfo::Settings& s=gtfo::settings;
 std::vector<std::string> tabs={"General","Style","Colors"},icons={"eye","shapes","palette"};
 eui::pill_tabs("##world",tabs,icons,tab_world);
 if(tab_world==0){
  eui::group("Containers");
  eui::row("Boxes and lockers","Unopened only");eui::toggle("##iboxes",s.item_containers);
  eui::begin_disabled(!s.item_containers);
  eui::checkbox("Show contents##icontents",s.item_contents);
  eui::checkbox("Show lock type##ilocks",s.item_locks);
  eui::checkbox("Hide empty containers##iempty",s.item_hide_empty);
  eui::end_disabled();
  eui::group("Doors");
  eui::row("Security doors","With what locks them; open doors are left out");eui::toggle("##idoors",s.item_doors);
  eui::begin_disabled(!s.item_doors);
  eui::checkbox("Show the zone behind the door##izones",s.item_zones);
  eui::end_disabled();
  eui::row("Bulkhead controllers","");eui::toggle("##ibulk",s.item_bulkheads);
  eui::row("Bioscan points","While a scan runs");eui::toggle("##iscans",s.item_scans);
  eui::group("Objects");
  eui::row("Terminals","With its password, password part or objective");eui::toggle("##iterms",s.item_terminals);
  eui::row("Spitters","Infection spitters on walls and ceilings");eui::toggle("##ispit",s.item_spitters);
 }
 else if(tab_world==1){
  box_rows("world",s.world,"A dot where the size is not known");
  label_rows("world",s.world,300.0);
 }
 else{
  eui::group("Colors");
  eui::row("Boxes and lockers","");eui::color_edit("##cbox",s.container_color,false);
  eui::row("Terminals","");eui::color_edit("##cterm",s.terminal_color,false);
  eui::row("Security doors","");eui::color_edit("##cdoor",s.door_color,false);
  eui::row("Bioscan points","");eui::color_edit("##cscan",s.scan_color,false);
  eui::row("Spitters","");eui::color_edit("##cspit",s.spitter_color,false);
 }
}
void page_map(){
 gtfo::Settings& s=gtfo::settings;
 std::vector<std::string> tabs={"General","Filter"},icons={"globe","funnel"};
 eui::pill_tabs("##map",tabs,icons,tab_map);
 if(tab_map==0){
  eui::group("Map ESP");
  eui::row("Enabled","Dots on the game's map (TAB) for enemies and items. Read only.");eui::toggle("##map",s.map);
  eui::begin_disabled(!s.map);
  eui::row("Dot size","Pixels");eui::slider_float("##mapsize",s.map_size,2.0,12.0,1);
  eui::checkbox("Show names##mapnames",s.map_names);
  eui::end_disabled();
  eui::begin_disabled(!s.map||!s.map_names);
  eui::row("Name zoom","Map pixels per metre from which names appear");eui::slider_float("##mapnamesfrom",s.map_names_from,1.0,40.0,0);
  eui::end_disabled();
  eui::group("Status");
  if(stats_begin("##mapnow")){
   if(gtfo::map_focus_at.load()==0)stat("Map","Not found yet (in a level?)",warn());
   else if(gtfo::map_open.load()!=0)stat("Map","Open: "+std::to_string(gtfo::map_dots.load())+" marks",good());
   else stat("Map","Closed");
   eui::end_table();
  }
 }
 else{
  eui::begin_disabled(!s.map);
  eui::group("Enemies");
  eui::row("Enemies","Round dots");eui::toggle("##mapenemies",s.map_enemies);
  eui::row("Color","Awake, or state unknown");eui::color_edit("##mapenemycol",s.map_enemy_color,false);
  eui::checkbox("Color by state (detecting yellow, scouts purple, patrols orange)##mapstates",s.map_states);
  eui::row("Asleep color","");eui::color_edit("##mapasleepcol",s.map_asleep_color,false);
  eui::group("Objects");
  eui::checkbox("Items (squares in their ESP colors)##mapitems",s.map_items);
  eui::checkbox("Containers##mapcontainers",s.map_containers);
  eui::checkbox("Terminals##mapterminals",s.map_terminals);
  eui::checkbox("Spitters##mapspitters",s.map_spitters);
  eui::end_disabled();
 }
}
void page_general(){
 gtfo::Settings& s=gtfo::settings;
 std::vector<std::string> tabs={"Overlay","Appearance","Config"},icons={"layers","palette","save"};
 eui::pill_tabs("##gen",tabs,icons,tab_gen);
 if(tab_gen==0){
  eui::group("ESP");
  eui::row("Enabled","Master switch for everything drawn");eui::toggle("##enabled",s.enabled);
  eui::row("Toggle key","Esc clears");eui::keybind("##togglekey",s.toggle_key);
  eui::group("Rendering");
  eui::row("Text size","Pixels");eui::input_float("##textpx",s.text_px,1.0,0);
  if(s.text_px<12.0)s.text_px=12.0;if(s.text_px>28.0)s.text_px=28.0;
  eui::row("Line thickness","Pixels");eui::slider_float("##thickness",s.box_thickness,1.0,4.0,1);
  eui::group("Watermark");
  eui::row("Watermark","A pill in a screen corner: name, state, frame rate. Drag it to another corner.");eui::toggle("##watermark",s.watermark);
 }
 else if(tab_gen==1){
  eui::group("Theme");
  std::vector<std::string> themes;for(int64 i=0;i<eui::THEME_COUNT;i+=1)themes.push_back(eui::THEME_NAMES[i]);
  if(eui::list_box("##theme",themes,s.theme,8))eui::theme_cipher(s.theme);
  eui::caption("The palette button in the title bar cycles themes too.");
 }
 else{
  eui::group("Config");
  eui::row("Saving","Automatic; "+gtfo::SETTINGS_FILE+" is created on its own");
  eui::row("Export","Copies all settings to the clipboard as text");
  if(eui::button_kind("Copy##cfgcopy",eui::BTN_SECONDARY,"copy")){
   if(gtfo::settings_to_clipboard())eui::notify(eui::NOTE_SUCCESS,"Settings copied","Paste them anywhere to keep or share them.",3.0);
   else eui::notify(eui::NOTE_ERROR,"Not copied","The clipboard could not be written.",4.0);
  }
  eui::row("Import","Applies settings text from the clipboard");
  if(eui::button_kind("Paste##cfgpaste",eui::BTN_SECONDARY,"download")){
   if(gtfo::settings_from_clipboard()){eui::theme_cipher(s.theme);eui::notify(eui::NOTE_SUCCESS,"Settings imported","Applied from the clipboard.",3.0);}
   else eui::notify(eui::NOTE_WARNING,"Nothing imported","The clipboard does not hold this script's settings.",4.0);
  }
  eui::row("Reset to defaults","Keeps the theme");
  if(eui::button_kind("Reset##defaults",eui::BTN_DANGER,"trash"))eui::open_modal(RESET_TITLE);
 }
}
void page_aim(){
 gtfo::Settings& s=gtfo::settings;gtfo::AimStatus a=gtfo::read_aim_status();
 std::vector<std::string> tabs={"General","Targeting","Smoothing","Visuals","Status"},icons={"mouse-pointer-click","radar","gauge","eye","activity"};
 eui::pill_tabs("##aim",tabs,icons,tab_aim);
 if(tab_aim==0){
  eui::group("Aimbot");
  eui::row("Enabled","Single player / private lobbies");eui::toggle("##aim",s.aim);
  std::string how="Moves the mouse to turn your view";
  if(s.aim_silent)how="View stays; shots go to the target (memory write)";
  int64 md=0;if(s.aim_silent)md=1;
  eui::row("Mode",how);std::vector<std::string> mm={"Mouse","Silent"};eui::segmented("##aimmode",mm,md);s.aim_silent=md==1;
  if(s.aim_silent){eui::row("FOV","Degrees, Silent mode");eui::slider_float("##aimsilentfov",s.aim_silent_fov,1.0,80.0,0);}
  if(!s.aim_silent){eui::row("FOV","Degrees, Mouse mode");eui::slider_float("##aimfov",s.aim_fov,1.0,60.0,0);}
  eui::group("Hotkey");
  eui::row("Aim key","Esc clears");eui::keybind("##aimkey",s.aim_key);
  eui::row("Activation","");std::vector<std::string> km={"Hold","Toggle"};eui::segmented("##aimkeymode",km,s.aim_key_mode);
 }
 else if(tab_aim==1){
  eui::group("Target selection");
  std::vector<std::string> pr={"Closest to crosshair","Closest distance","Highest damage"};
  eui::row("Priority","");eui::combo("##aimprio",pr,s.aim_priority);
  eui::row("Max distance","Metres");eui::slider_float("##aimdist",s.aim_distance,10.0,300.0,0);
  eui::checkbox("Sticky target (keep it until the key is released)##aimsticky",s.aim_sticky);
  eui::group("Hitbox");
  std::vector<std::string> pm={"Weak spot","Body","Nearest"};
  std::string ad="";if(s.aim_part==0)ad="Once broken: the limbs one by one, then the body";
  eui::row("Hitbox",ad);eui::combo("##aimpart",pm,s.aim_part);
  eui::group("Visibility check");
  eui::row("Visible only","Never aims through walls");eui::toggle("##aimvis",s.aim_visible);
  eui::begin_disabled(!s.aim_visible);
  eui::checkbox("Aim at an exposed part when the hitbox is hidden##aimexp",s.aim_exposed);
  eui::end_disabled();
  eui::caption("Level geometry: "+gtfo::read_world_note());
 }
 else if(tab_aim==2){
  eui::group("Delays");
  eui::row("Reaction time","ms before acting on a new target");eui::slider_float("##aimreact",s.aim_reaction,0.0,500.0,0);
  eui::row("Target switch delay","ms");eui::slider_float("##aimswitch",s.aim_switch,0.0,1000.0,0);
  if(!s.aim_silent){
   eui::group("Mouse");
   eui::row("Smoothing","1 = instant");eui::slider_float("##aimsmooth",s.aim_smooth,1.0,20.0,0);
   std::string cal="Not calibrated yet";
   if(a.per_yaw!=0)cal="Yaw "+gtfo::fixed1(a.per_yaw*1000.0)+" / pitch "+gtfo::fixed1(a.per_pitch*1000.0)+" deg per 1000 counts";
   eui::row("Sensitivity calibration",cal);
   if(eui::icon_button("##aimcal","refresh-cw","Recalibrate (after changing the game's sensitivity)")){s.aim_cal_yaw=0;s.aim_cal_pitch=0;eui::notify(eui::NOTE_INFO,"Calibration cleared","Measured again on the next lock.",3.0);}
  }
  else if(eui::header("Advanced",false)){
   eui::row("Frame prediction","Uses this frame's view angles and recoil, not the last frame drawn");eui::toggle("##aimsilentlead",s.aim_silent_lead);
  }
 }
 else if(tab_aim==3){
  eui::group("Overlay");
  eui::row("FOV circle","");eui::toggle("##aimdrawfov",s.aim_draw_fov);
  eui::begin_disabled(!s.aim_draw_fov);
  eui::row("FOV circle color","");eui::color_edit("##aimfovcol",s.aim_fov_color,false);
  eui::end_disabled();
  eui::separator();
  eui::row("Target marker","A ring on the hitbox aimed at");eui::toggle("##aimdrawtar",s.aim_draw_target);
  eui::begin_disabled(!s.aim_draw_target);
  eui::row("Target marker color","");eui::color_edit("##aimtarcol",s.aim_target_color,false);
  eui::end_disabled();
 }
 else{
  eui::group("Status");
  if(stats_begin("##aimnow")){
   if(a.state=="Locked")stat("State",a.state,good());else stat("State",a.state);
   std::string tgt="-";
   if(!a.target.empty()){tgt=a.target+"  |  "+std::to_string(static_cast<int64>(a.distance+0.5))+" m  |  "+gtfo::fixed1(a.error)+" deg off";if(a.multi>0)tgt+="  |  x"+gtfo::fixed1(a.multi)+" damage";}
   stat("Target",tgt);
   if(s.aim_silent)stat("Writes",std::to_string(a.moves));
   else{
    stat("Mouse moves",std::to_string(a.moves)+"  |  "+std::to_string(a.rate)+" per second");
    stat("Sight offset",gtfo::fixed1(a.sight)+" deg from screen centre");
   }
   eui::end_table();
  }
 }
}
void page_recoil(){
 gtfo::Settings& s=gtfo::settings;gtfo::RcsStatus st=gtfo::read_rcs_status();
 std::vector<std::string> tabs={"General","Status"},icons={"arrow-up-down","activity"};
 eui::pill_tabs("##rcs",tabs,icons,tab_rcs);
 if(tab_rcs==0){
  eui::group("Recoil control");
  eui::row("Enabled","Mouse only. Single player / private lobbies");eui::toggle("##rcs",s.rcs);
  eui::begin_disabled(!s.rcs);
  eui::group("Strength");
  eui::row("Vertical","%; 100 holds your aim");eui::slider_float("##rcsv",s.rcs_vertical,0.0,200.0,0);
  eui::row("Horizontal","%");eui::slider_float("##rcsh",s.rcs_horizontal,0.0,200.0,0);
  eui::group("Humanization");
  eui::row("Start after shot","Shots of a burst left uncompensated");eui::input_int("##rcsafter",s.rcs_start_after,1);
  if(s.rcs_start_after<0)s.rcs_start_after=0;if(s.rcs_start_after>10)s.rcs_start_after=10;
  eui::row("Smoothing","1 = instant");eui::slider_float("##rcssmooth",s.rcs_smooth,1.0,20.0,0);
  eui::row("Randomization","% per shot");eui::slider_float("##rcsrand",s.rcs_random,0.0,50.0,0);
  eui::end_disabled();
 }
 else{
  eui::group("Status");
  if(stats_begin("##rcsnow")){
   std::string state=st.state;if(st.rate>0&&s.rcs)state+="  |  "+std::to_string(st.rate)+" checks per second";
   stat("State",state);
   if(st.per_yaw!=0){float64 py=st.per_yaw<0?-st.per_yaw:st.per_yaw,pp=st.per_pitch<0?-st.per_pitch:st.per_pitch;stat("Sensitivity","Yaw "+gtfo::fixed1(py*1000.0)+" / pitch "+gtfo::fixed1(pp*1000.0)+" deg per 1000 counts");}
   else stat("Sensitivity","Not calibrated: let the aimbot lock once",warn());
   std::string back="-";
   if(st.moves>0)back=gtfo::fixed1(st.pulled_y)+" deg vertical, "+gtfo::fixed1(st.pulled_x)+" deg horizontal in "+std::to_string(st.moves)+" moves  |  burst "+std::to_string(st.burst);
   stat("Compensated",back);
   if(st.missed>0)stat("Skipped",std::to_string(st.missed)+": "+st.missed_why,warn());
   else stat("Skipped","0");
   eui::end_table();
  }
 }
}
void page_melee(){
 gtfo::Settings& s=gtfo::settings;
 std::vector<std::string> tabs={"Damage preview","Auto release","Aim assist","Status"},icons={"heart","zap","mouse-pointer-click","activity"};
 eui::pill_tabs("##melee",tabs,icons,tab_melee);
 if(tab_melee==0){
  eui::group("Damage preview");
  eui::row("Enabled","The health bar shows what is left after your next hit. Read only.");eui::toggle("##dmgprev",s.dmg_preview);
  eui::caption("Target: the enemy under the crosshair, or the nearest one to it, at any distance. Includes charge, weak spots and back hits. Works with guns. \"far\" = out of melee range.");
 }
 else if(tab_melee==1){
  eui::group("Auto release");
  eui::row("Enabled","Releases a held charge when the hit would land. Mouse only.");eui::toggle("##mrel",s.melee_release);
  eui::begin_disabled(!s.melee_release);
  eui::row("Minimum charge","% of the full charge time");eui::slider_float("##mrelat",s.melee_release_at,50.0,100.0,0);
  eui::group("Conditions");
  eui::checkbox("Weak spot only##mrelweak",s.melee_release_weak);
  eui::checkbox("Lethal hit only##mrelkill",s.melee_release_kill);
  eui::end_disabled();
  eui::caption("Range is the weapon's own, read from the game. Damage grows with the cube of the charge.");
 }
 else if(tab_melee==2){
  eui::group("Aim assist");
  eui::row("Enabled","Aims at an enemy in range while a charge is held. No key needed.");eui::toggle("##maim",s.melee_aim);
  eui::begin_disabled(!s.melee_aim);
  std::vector<std::string> parts={"Weak spot","Body","Nearest"};
  eui::row("Hitbox","");eui::combo("##maimpart",parts,s.melee_aim_part);
  eui::row("FOV","Degrees");eui::slider_float("##maimfov",s.melee_aim_fov,5.0,90.0,0);
  eui::row("Extra range","Metres beyond the weapon's range");eui::slider_float("##maimextra",s.melee_aim_extra,0.0,5.0,1);
  eui::end_disabled();
  eui::caption("Smoothing and the visibility check come from the Aimbot page.");
 }
 else{
  int64 ks=gtfo::strike_state.load(),rc=gtfo::strike_reach_cm.load(),pc=gtfo::strike_charge_pc.load();
  eui::group("Charge");
  float64 frac=0.0;if(pc>=0)frac=static_cast<float64>(pc)/100.0;
  eui::progress_bar(frac);
  eui::group("Status");
  if(stats_begin("##meleenow")){
   if(ks==3)stat("State",melee_state_text(ks),good());else if(ks==5)stat("State",melee_state_text(ks),warn());else stat("State",melee_state_text(ks));
   if(rc>0)stat("Weapon range",gtfo::fixed1(static_cast<float64>(rc)/100.0)+" m");else stat("Weapon range","-");
   stat("Auto releases",std::to_string(gtfo::strike_clicks.load()));
   eui::end_table();
  }
 }
}
void page_misc(){
 gtfo::Settings& s=gtfo::settings;
 std::vector<std::string> tabs={"No fog","Auto hack","Bullet tracers"},icons={"droplets","terminal","chart-line"};
 eui::pill_tabs("##misc",tabs,icons,tab_misc);
 if(tab_misc==0){
  eui::group("No fog");
  eui::row("Enabled","Removes the level's fog on your screen");eui::toggle("##nofog",s.no_fog);
  eui::caption("Memory write; restored when turned off or on unload. Scream and repeller effects are unchanged.");
  eui::group("Status");
  if(stats_begin("##fognow")){
   int64 fg=gtfo::fog_state.load();
   if(fg==2)stat("State","Active",good());else if(fg==1)stat("State","Waiting for a level",warn());else stat("State","Off");
   eui::end_table();
  }
 }
 else if(tab_misc==1){
  eui::group("Auto hack");
  eui::row("Enabled","Solves the hacking tool's timing game. Mouse only.");eui::toggle("##autohack",s.auto_hack);
  int64 hs=gtfo::hack_state.load();
  eui::group("Progress");
  float64 done=0.0;if(hs==3)done=static_cast<float64>(gtfo::hack_level.load())/3.0;if(hs==5)done=1.0;
  eui::progress_bar(done);
  eui::group("Status");
  if(stats_begin("##hacknow")){
   if(hs==3||hs==5)stat("State",hack_state_text(hs),good());else if(hs==4)stat("State",hack_state_text(hs),warn());else stat("State",hack_state_text(hs));
   stat("Clicks",std::to_string(gtfo::hack_clicks.load()));
   eui::end_table();
  }
 }
 else{
  eui::group("Bullet tracers");
  eui::row("Enabled","A line along each of your shots. Read only.");eui::toggle("##tracer",s.tracer);
  eui::begin_disabled(!s.tracer);
  eui::row("Duration","Seconds");eui::slider_float("##tracersec",s.tracer_seconds,0.2,15.0,1);
  eui::row("Thickness","Pixels");eui::slider_float("##tracerthick",s.tracer_thickness,1.0,5.0,1);
  eui::checkbox("Show damage numbers##tracerdmg",s.tracer_damage);
  eui::group("Colors");
  eui::row("Miss","");eui::color_edit("##tracercol",s.tracer_color,false);
  eui::row("Hit","");eui::color_edit("##tracerhitcol",s.tracer_hit_color,false);
  eui::end_disabled();
  eui::caption("Shots recorded: "+std::to_string(gtfo::trace_count.load()));
 }
}
void page_status(){
 gtfo::Shared s=gtfo::read_shared();
 std::vector<std::string> tabs={"Game","Performance","About"},icons={"cpu","chart-line","info"};
 eui::pill_tabs("##status",tabs,icons,tab_status);
 if(tab_status==0){
  eui::group("Game");
  if(stats_begin("##statgame")){
   if(s.pid!=0)stat("Process",gtfo::TARGET+"  |  PID "+std::to_string(s.pid),good());
   else stat("Process","Not running",warn());
   if(s.problem)stat("State",s.status,bad());else stat("State",s.status);
   gtfo::Watch w=gtfo::read_watch();stat("Memory reads",w.state);
   stat("Entities",std::to_string(s.enemies)+" enemies, "+std::to_string(s.teammates)+" teammates, "+std::to_string(s.drawn)+" drawn");
   stat("Items",std::to_string(s.pickups)+" pickups, "+std::to_string(s.boxes)+" unopened boxes, "+std::to_string(s.items_drawn)+" drawn");
   stat("Classes",std::to_string(s.classes)+" resolved in "+ms(s.index_us));
   stat("Level geometry",gtfo::read_world_note());
   eui::end_table();
  }
 }
 else if(tab_status==1){
  eui::group("Overlay frame time (ms)");
  eui::plot_lines("##framems",frame_ms,130.0,0.0,0.0);
  eui::group("Entity scan time (ms)");
  eui::plot_bars("##scanms",scan_ms,110.0,0.0,0.0);
  eui::group("Latest");
  if(stats_begin("##stattime")){
   stat("Overlay frame",ms(s.paint_us));
   stat("Entity scan",ms(s.scan_us)+"  |  5 per second");
   stat("Item scan",ms(s.item_us)+"  |  1 per second");
   eui::end_table();
  }
 }
 else{
  eui::group("About");
  if(stats_begin("##about")){
   stat("Script",gtfo::NAME);
   stat("Version",gtfo::VERSION);
   stat("Config file",gtfo::SETTINGS_FILE);
   if(gtfo::LOG_TO_FILE)stat("Log file",gtfo::LOG_FILE+" (cleared on each load)");
   eui::end_table();
  }
  eui::caption("External: reads memory through PCX, draws on its overlay, moves and clicks the mouse. Combat features are meant for single player and private lobbies.");
 }
}
void notify_changes(const gtfo::Shared& s){
 if(s.pid!=seen_pid){
  if(s.pid!=0)eui::notify(eui::NOTE_SUCCESS,"Attached",gtfo::TARGET+"  |  PID "+std::to_string(s.pid),4.0);
  else if(seen_pid!=0)eui::notify(eui::NOTE_WARNING,"Detached",gtfo::TARGET+" is no longer running.",5.0);
  seen_pid=s.pid;
 }
 std::string problem="";if(s.problem)problem=s.status;
 if(problem!=seen_problem){if(!problem.empty())eui::notify(eui::NOTE_ERROR,gtfo::NAME+" stopped",problem,8.0);seen_problem=problem;}
}
void draw(int64 widget){
 if(gtfo::loaded.load()==0)return;
 eui::begin_frame();
 gtfo::Shared s=gtfo::read_shared();
 notify_changes(s);
 keep(frame_ms,static_cast<float64>(s.paint_us)/1000.0);keep(scan_ms,static_cast<float64>(s.scan_us)/1000.0);
 std::string foot="Not attached";if(s.pid!=0)foot=gtfo::TARGET+"  |  PID "+std::to_string(s.pid);
 eui::hub_footer(foot,"v"+gtfo::VERSION);
 if(gtfo::settings.watermark){std::string wm="Not attached";if(s.pid!=0)wm=std::to_string(s.enemies)+" enemies";eui::watermark(gtfo::NAME,wm,true);}
 else eui::watermark_hide();
 bool open=eui::begin_host_hub(gtfo::NAME);
 if(open){
  if(eui::hub_palette_clicked()){gtfo::settings.theme=(gtfo::settings.theme+1)%eui::THEME_COUNT;eui::theme_cipher(gtfo::settings.theme);}
  eui::hub_section("Main");
  if(eui::hub_tab("Dashboard","layout-dashboard","Feature switches, session"))page_home();
  eui::hub_section("Visuals");
  if(eui::hub_tab("Enemies","users","Enemy and teammate ESP"))page_monsters();
  if(eui::hub_tab("Items","package","Item ESP"))page_items();
  if(eui::hub_tab("World","box","Containers, doors, terminals"))page_world();
  if(eui::hub_tab("Map","globe","Map ESP"))page_map();
  eui::hub_section("Combat");
  if(eui::hub_tab("Aimbot","radar","Mouse or silent aim"))page_aim();
  if(eui::hub_tab("Recoil","arrow-up-down","Recoil control"))page_recoil();
  if(eui::hub_tab("Melee","zap","Damage preview, auto release, aim assist"))page_melee();
  eui::hub_section("Misc");
  if(eui::hub_tab("Misc","sparkles","No fog, auto hack, bullet tracers"))page_misc();
  eui::hub_section("Settings");
  if(eui::hub_tab("Settings","settings","Overlay, appearance, config"))page_general();
  if(eui::hub_tab("Status","activity","Game, performance, about"))page_status();
 }
 eui::end_hub();
 if(open){
  if(eui::begin_modal(RESET_TITLE,420.0)){
   eui::text_wrapped("Every option goes back to its default. The theme is kept. This cannot be undone.",eui::theme.text_muted);
   eui::spacing(6.0);
   float64 half=floor((eui::cur_w-24.0-6.0)*0.5);
   eui::next_width(half);
   if(eui::button_kind("Reset##resetyes",eui::BTN_DANGER,"")){
    int64 theme=gtfo::settings.theme;gtfo::settings=gtfo::default_settings();gtfo::settings.theme=theme;
    eui::notify(eui::NOTE_SUCCESS,"Settings reset","The defaults are back.",3.0);eui::close_modal();
   }
   eui::same_line(6.0);
   eui::next_width(half);
   if(eui::button_kind("Cancel##resetno",eui::BTN_SECONDARY,""))eui::close_modal();
   eui::end_modal();
  }
 }
 else eui::close_modal();
 autosave();
 eui::end_frame();
}
}
int64 main(){
 gtfo::load_settings();
 gtfo::load_font();
 gtfo::loaded.store(1);
 gtfo_ui::scan_routine=register_routine(reinterpret_cast<int64>(gtfo::scan_callback),0);
 gtfo_ui::paint_routine=register_routine(reinterpret_cast<int64>(gtfo::paint_callback),0);
 gtfo_ui::aim_routine=register_routine(reinterpret_cast<int64>(gtfo::aim_callback),0);
 gtfo_ui::world_routine=register_routine(reinterpret_cast<int64>(gtfo::world_callback),0);
 gtfo_ui::rcs_routine=register_routine(reinterpret_cast<int64>(gtfo::rcs_callback),0);
 gtfo_ui::trace_routine=register_routine(reinterpret_cast<int64>(gtfo::trace_callback),0);
 if(gtfo_ui::scan_routine==-1||gtfo_ui::paint_routine==-1||gtfo_ui::aim_routine==-1||gtfo_ui::world_routine==-1||gtfo_ui::rcs_routine==-1||gtfo_ui::trace_routine==-1){
  gtfo::loaded.store(0);gtfo_ui::stop_routines();println("[gtfo-esp] ROUTINE_REGISTER_FAILED");return 0;
 }
 eui::theme_cipher(gtfo::settings.theme);
 if(!eui::host_create(gtfo::NAME,1000,680,reinterpret_cast<int64>(gtfo_ui::draw))){
  println("[gtfo-esp] Could not register in the PCX taskbar; the ESP runs with the saved settings.");
 }
 println("[gtfo-esp] Loaded v"+gtfo::VERSION+". Open the PCX menu: "+gtfo::NAME+" is in its taskbar.");
 return 1;
}
int64 unload(){
 gtfo::loaded.store(0);
 gtfo_ui::stop_routines();
 sleep_us(60000);
 std::string text=gtfo::settings_text(gtfo::settings);if(text!=gtfo::saved_text)gtfo::write_file(gtfo::SETTINGS_FILE,text);
 gtfo::silent_stop();gtfo::fog_restore();
 eui::host_destroy();gtfo::scan_mem.close();gtfo::paint_mem.close();gtfo::aim_mem.close();gtfo::world_mem.close();gtfo::rcs_mem.close();gtfo::trace_mem.close();gtfo::hack_mem.close();gtfo::fog_mem.close();gtfo::strike_mem.close();
 println("[gtfo-esp] Unloaded");return 0;
}
