varying vec4 oPosition;
varying vec4 oNormal;

vec2 dispHash(int i, int j);
vec3 colHash(int i, int j);
vec3 vor2d(vec2 pos);

void main() 
{
   vec4 lightPos = vec4(10.0, 5.0, 1.0, 1.0);
    vec4 V = oPosition;
    vec4 L = normalize(lightPos - V);
    vec4 N = normalize(oNormal);
    
    vec2 pos = gl_FragCoord.xy;              // 仮のグリッド空間へスケーリング
    vec3 col = vor2d(pos);              // Voronoi色の計算
    
    vec4 amb = vec4(0.1, 0.1, 0.1, 1.0);
    vec4 diff = vec4(col, 1.0);
    vec4 spec = vec4(1.0, 1.0, 1.0, 1.0);
    float shiny = 16.0;
    vec4 lcol = vec4(1.0);  // 白色光
    
    // 反射・視線ベクトル
    vec4 R = reflect(-L, N);
    vec4 View = normalize(-V);

    // 拡散と鏡面成分
    float ndl = clamp(dot(N, L), 0.0, 1.0);
    float vdr = pow(clamp(dot(View, R), 0.0, 1.0), shiny);

    vec4 lin = vec4(0.0);
    lin += amb * lcol;
    lin += ndl * diff * lcol;      // vorColor を拡散成分に使う
    lin += vdr * spec * lcol;

    gl_FragColor = lin;
 
}

vec3 vor2d(vec2 pos) 
{
    float step = 10.0;

    int xi = int(floor(pos.x / step));
    int yj = int(floor(pos.y / step));

    ivec2 nearest;
    float min_dist = 1e5;

    for (int i = xi - 1; i <= xi + 1; ++i) 
    {
        for (int j = yj - 1; j <= yj + 1; ++j) 
        {
            vec2 disp = dispHash(i, j);
            vec2 seed = vec2((float(i) + disp.x) * step, (float(j) + disp.y) * step);
            float dist = length(pos - seed);
            if (dist < min_dist) 
            {
                min_dist = dist;
                nearest = ivec2(i, j);
            }
        }
    }

    vec3 col = colHash(nearest.x, nearest.y);
    return col;
}

vec2 dispHash(int i, int j) 
{
    float x = float(i);
    float y = float(j);
    for (int k = 0; k < 2; ++k) {
        x = mod(87.0 * x + 23.0 * y, 257.0);
        y = mod(87.0 * x + 23.0 * y, 1009.0);
    }
    return vec2(x / 257.0, y / 1009.0);
}

vec3 colHash(int i, int j)
{
    float r = float(i);
    float g = float(j);
    float b = float(i+j);
    for(int i = 0 ; i< 2 ;++i)
    {
	r = mod(r * 87.0 + g * 23.0 + 125.0 * b, 257.0);
	g = mod(r * 87.0 + g * 23.0 + 125.0 * b, 1009.0);
	b = mod(r * 87.0 + g * 23.0 + 125.0 * b, 21001.0);
    }
    
    return vec3(r/257.0,g/1009.0,b/21001.0);
}
