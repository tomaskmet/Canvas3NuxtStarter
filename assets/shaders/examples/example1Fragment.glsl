varying float vNoise;
varying vec2 vUv;
uniform sampler2D uImage;
uniform float time;
// built-in: element size (CSS px) and image size (px)
uniform vec2 uMeshSize;
uniform vec2 uTextureSize;

// object-fit: cover - no change when the element has the image's aspect ratio
vec2 coverUv(vec2 raw) {
    if (uMeshSize.y <= 0.0 || uTextureSize.y <= 0.0) return raw;
    float meshAspect = uMeshSize.x / uMeshSize.y;
    float textureAspect = uTextureSize.x / uTextureSize.y;
    vec2 uv = raw;
    if (meshAspect > textureAspect) {
        float s = textureAspect / meshAspect;
        uv.y = uv.y * s + (1.0 - s) * 0.5;
    } else {
        float s = meshAspect / textureAspect;
        uv.x = uv.x * s + (1.0 - s) * 0.5;
    }
    return uv;
}

void main()	{

    vec2 newUV = coverUv(vUv);

    vec2 p = newUV;
    float x = 2.0 ;
    x = smoothstep(.0,1.0,(x*2.0+p.y-1.0));
    vec4 f = mix(
    texture2D(uImage, (p-.5)*(1.-x)+.5),
    texture2D(uImage, (p-.5)*x+.5),
    x);

    gl_FragColor = f * vec4(1.0 , 1.0, 1.0 , 1.0 );
    gl_FragColor.rgb += 0.05*vec3(vNoise);


}