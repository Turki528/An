// Neural Aurora Fragment Shader (GLSL ES 1.00)
// يتفاعل مع نسبة إنجاز المشروع (u_progress) وحركة المؤشر (u_mouse)
precision mediump float;

uniform vec2 u_resolution;
uniform float u_time;
uniform vec2 u_mouse;
uniform float u_progress; // 0.0 -> 1.0

void main() {
    vec2 uv = (gl_FragCoord.xy - 0.5 * u_resolution.xy) / min(u_resolution.x, u_resolution.y);
    vec2 m = (u_mouse - 0.5) * 0.6;
    float t = u_time * 0.45;

    float wave = sin(uv.x * 4.0 + t + m.x * 3.0) * cos(uv.y * 3.5 - t * 0.8 + m.y * 3.0);
    float glow = 0.08 / (abs(uv.y + wave * 0.25) + 0.09);

    vec3 lowColor = vec3(0.95, 0.30, 0.42);   // أحمر/وردي عند انخفاض الإنجاز
    vec3 highColor = vec3(0.10, 0.85, 0.68);  // فيروزي/زمردي عند ارتفاع الإنجاز
    vec3 accent = mix(lowColor, highColor, clamp(u_progress, 0.0, 1.0));

    vec3 col = vec3(0.04, 0.06, 0.13) + accent * glow * 0.55;
    gl_FragColor = vec4(col, 1.0);
}
