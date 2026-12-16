<template>
  <div class="">
    <Container additional-class="examples-box">
      <h2 class="heading-2 box-heading">
        <CanvasHeadline text="EXAMPLES" />
      </h2>
      <div>
        <div class="examples-row">
          <div class="example-wrapper">
            <h3 class="body-l heading-example">Add images to scene</h3>
            <img
              v-canvas3-image="{
                shaderName: 'example1',
              }"
              :src="'/images/new/02.webp'"
              alt="building"
            />
            <CodeSnippet :code="codeExample1" />
          </div>

          <div
            class="example-wrapper"
            @mouseenter="example1Hover = true"
            @mouseleave="example1Hover = false"
          >
            <h3 class="body-l heading-example">
              Add shader uniforms
              <span class="hover-state">
                (hover:
                <span
                  class="hover-dot"
                  :class="{ active: example1Hover }"
                  role="img"
                  :aria-label="example1Hover ? 'on' : 'off'"
                />)
              </span>
            </h3>
            <img
              v-canvas3-image="{
                uniforms: ex2ImageUniforms,
                shaderName: 'example0',
              }"
              :src="'/images/new/04.webp'"
              alt="building"
            />
            <CodeSnippet :code="codeExample2" />
          </div>
        </div>
        <div class="example-row-second">
          <div class="example-head">
            <h3 class="body-l heading-example">
              Directive for scroll manipulation and feedback
            </h3>
            <p class="body-s example-description">
              Use directive for scroll manipulation and feedback. All
              Canvas3Image or Canvas3Text get activated automatically by uAniIn
              uniform float variable
            </p>
          </div>
          <div class="examples-row">
            <div
              v-canvas3-scroll-action="example3ScrollOptions"
              class="example-wrapper sm"
            >
              <div class="code-example-wrapper">
                <p class="example-txt body-s">
                  Scroll speed: {{ example3Speed.toFixed(2) }}
                  <span ref="scrollSpeedAniEl" class="scroll-speed-ani" />
                </p>
                <img
                  v-canvas3-image="{
                    uniforms: {
                      uTransition: {
                        value: example3Speed,
                        duration: 0,
                        ease: 'linear',
                      },
                      uTextureMaskNoise: {
                        value: animationAssets.getTextureMaskNoise(),
                      },
                      uTexturePrevious: {
                        value: animationAssets.getTextureDefaultImage(),
                      },
                    },
                    shaderName: 'example0',
                  }"
                  :src="'/images/new/05.webp'"
                  alt="sky"
                />
                <CodeSnippet :code="codeExample3" />
              </div>
            </div>
            <div
              v-canvas3-scroll-action="example4OuterOptions"
              class="example-4 example-wrapper sm"
            >
              <!--              xxx1-->
              <div v-canvas3-scroll-action="example4InnerOptions">
                <p class="example-txt body-s">
                  Set Scroll speed of elements
                  <span ref="exampleActivateTxtEl" class="example-activate-txt"
                    >Activated</span
                  >
                </p>
                <img
                  v-canvas3-image="{
                    shaderName: 'example0',
                    uniforms: {
                      uTransition: {
                        duration: 0.35,
                        value: uAniInExample4Value,
                        ease: 'linear',
                      },
                      uTextureMaskNoise: {
                        value: animationAssets.getTextureMaskNoise(),
                      },
                      uTexturePrevious: {
                        value: animationAssets.getTextureDefaultBlack(),
                      },
                    },
                  }"
                  :src="'/images/new/06.webp'"
                  alt="sky"
                />
              </div>
              <CodeSnippet :code="codeExample4" />
            </div>
            <div
              id="fixedParent"
              v-canvas3-scroll-action="{
                activeRange: 0.9,
                fixToParent: {
                  containerId: 'fixedParent',
                  fixPosition: 0,
                  margin: 0,
                },
              }"
              class="fixed-scroll-example example-wrapper sm"
            >
              <div>
                <p class="example-txt body-s">Fix element to Parent</p>
                <img
                  v-canvas3-image="{
                    uniforms: {
                      uHover: {
                        value: example2Hover ? 1 : 0,
                        duration: 0.55,
                        ease: 'linear',
                      },
                    },
                    shaderName: 'example1',
                  }"
                  :src="'/images/new/07.webp'"
                  alt="building"
                />
                <CodeSnippet :code="codeExample5" />
              </div>
            </div>
          </div>
        </div>
        <div class="example-row-msdf">
          <div class="example-head">
            <h3 class="body-l heading-example">
              MSDF text with v-canvas3-text
            </h3>
            <p class="body-s example-description">
              Text is drawn in WebGL from a multi-channel signed distance field
              (MSDF) font atlas. Each glyph stores its distance to the outline
              in the red, green and blue channels, so edges and sharp corners
              stay crisp at any size, and the shader can reshape every letter.
              The directive reads the element's font, size and layout from CSS.
            </p>
          </div>
          <div class="example-side-row">
            <div
              v-canvas3-scroll-action="exampleMsdfScrollOptions"
              class="msdf-example"
            >
              <div
                v-canvas3-text="{
                  fontName: 'formula',
                  shaderName: 'textCRTG',
                  uniforms: {
                    uTextAniIn: {
                      value: exampleMsdfActive ? 1 : 0,
                      duration: 1.35,
                      ease: 'linear',
                    },
                    uSweepAngle: { value: 270 },
                  },
                }"
                style="color: transparent"
                class="msdf-example-text"
              >
                MSDF
              </div>
            </div>
            <div class="example-side-code">
              <CodeSnippet :code="codeExampleMsdf" />
            </div>
          </div>
        </div>
        <div class="example-row-gltf">
          <div class="example-head">
            <h3 class="body-l heading-example">
              3D models with v-canvas3-gltf-model
            </h3>
            <p class="body-s example-description">
              Load a GLTF model into the same WebGL scene as the images and
              text. With followElement the model sits on its element and scrolls
              with it, and its keyframes play while the element crosses the
              screen - here the light turns from red to blue.
            </p>
          </div>
          <div class="example-side-row">
            <div class="gltf-example">
              <div v-canvas3-gltf-model="davidBinding" class="model-box" />
            </div>
            <div class="example-side-code">
              <CodeSnippet :code="codeExampleGltf" />
            </div>
          </div>
        </div>
      </div>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import CodeSnippet from "~/components/common/CodeSnippet.vue";
import CanvasHeadline from "~/components/common/CanvasHeadline.vue";
import gsap from "gsap";
import type { ScrollActionBinding } from "@canvas3/nuxt";
import { useAnimationAssets } from "~/stores/animationAssets";

const example1Hover = ref(false);
const example3Speed = ref(0);
const uAniInExample4Value = ref(0);
const example2Hover = ref(false);
const scrollSpeedAniEl = ref<HTMLElement | null>(null);
const exampleActivateTxtEl = ref<HTMLElement | null>(null);

const onExample3Scroll = (item: ScrollActionBinding, speed: number) => {
  example3Speed.value = speed;
  gsap.to(scrollSpeedAniEl.value, {
    width: `${speed * 100}%`,
    duration: 0.1,
  });
};

const animationAssets = useAnimationAssets();

const codeExample1 = `
  <img
    v-canvas3-image="{
      shaderName: 'example1',
    }"
    :src="'images/01.webp'"
  />
`;

const codeExample2 = `
  <img
    v-canvas3-image="{
      uniforms: uniforms,
      shaderName: 'example0',
    }"
    :src="'images/01.webp'"
  />
`;

const codeExample3 = `
  v-canvas3-scroll-action="{
    activeRange: 0.9,
    onScrollCallback: (item, speed) => {
      // do something on scroll
    },
  }"
`;

const codeExample4 = `
  v-canvas3-scroll-action="{
    activeRange: 0.7,
    scrollSpeedSetTo: { value: 0.3 },
    bidirectionalActivation: true,
    activateCallback: (item, speed) => {
      // do something when activated
    },
  }"
`;

const codeExample5 = `
  v-canvas3-scroll-action="{
    activeRange: 0.9,
    fixToParent: {
      containerId: 'fixedParent',
      fixPosition: 0,
      margin: 0,
    },
  }"
`;

const codeExampleMsdf = `
  <div
    v-canvas3-text="{
      shaderName: 'textCRTG',
      uniforms: {
        uTextAniIn: {
          value: textActive ? 1 : 0,
          duration: 1.35,
          ease: 'linear',
        },
        uSweepAngle: { value: 270 },
      },
    }"
  >
    MSDF
  </div>
`;

const exampleMsdfActive = ref(false);

const exampleMsdfScrollOptions = {
  activeRange: 0.8,
  activateOnce: true,
  activateCallback: () => {
    exampleMsdfActive.value = true;
  },
};

const codeExampleGltf = `
  <div v-canvas3-gltf-model="davidBinding" class="model-box" />

  const davidBinding = ref({
    url: '/gltf/david_head/scene.gltf',
    name: 'follow-david',
    followElement: true,
    lighting: {...},
    positioning: {...},
    appearAnimation: {...},
  })
`;

const davidBinding = ref({
  url: "/gltf/david_head/scene.gltf",
  name: "follow-david",
  followElement: true,
  lighting: {
    environment: "room",
    environmentIntensity: 0.05,
    defaultLights: false,
    lights: [
      {
        id: "davidKey",
        type: "directional" as const,
        color: 0xff0000,
        intensity: 1.5,
        position: { x: -1, y: 0, z: 0.5 },
      },
    ],
  },
  positioning: {
    // only the light is animated - the appear animation keeps the position, rotation and scale
    keyframes: [
      {
        id: "light-red-to-blue",
        start: 0,
        end: 0.5,
        from: {
          lights: {
            davidKey: { color: 0xff0000, position: { x: -1, y: 0, z: 0.5 } },
          },
          rotation: { x: 0, y: -Math.PI / 2, z: 0 },
        },
        to: {
          lights: {
            davidKey: { color: 0xff00ef, position: { x: 0, y: 1, z: 0.5 } },
          },
          rotation: { x: 0, y: 0, z: 0 },
        },
      },
      {
        id: "light-red-to-blue",
        start: 0.5,
        end: 1,
        from: {
          lights: {
            davidKey: { color: 0xff00ef, position: { x: 0, y: 1, z: 0.5 } },
          },
          rotation: { x: 0, y: 0, z: 0 },
        },
        to: {
          lights: {
            davidKey: { color: 0x0000ff, position: { x: 1, y: 0, z: 0.5 } },
          },
          rotation: { x: 0, y: Math.PI / 2, z: 0 },
        },
      },
    ],
  },
  appearAnimation: {
    from: {
      scale: { x: 0.5, y: 0.5, z: 0.5 },
      rotation: { x: 0, y: -1, z: 0 },
      position: { x: 0, y: -0.1, z: 0 },
    },
    to: {
      scale: { x: 1, y: 1, z: 1 },
      rotation: { x: 0, y: -Math.PI / 2, z: 0 },
      position: { x: 0, y: 0, z: 0 },
    },
    duration: 1200,
  },
});

const ex2ImageUniforms = computed(() => {
  return {
    uTransition: {
      value: example1Hover.value ? 1 : 0,
      duration: 0.3,
      ease: "linear",
    },
    uTextureMaskNoise: { value: animationAssets.getTextureMaskNoise() },
    uTexturePrevious: { value: animationAssets.getTextureDefaultImage() },
  };
});

const example3ScrollOptions = computed(() => ({
  activeRange: 0.9,
  onScrollCallback: onExample3Scroll,
}));

const example4OuterOptions = {
  activeRange: 1,
  scrollSpeedSetTo: { value: 0.3, duration: 0 },
};

const example4InnerOptions = {
  activeRange: 0.7,
  activateCallback: () => {
    const tl = gsap.timeline();
    tl.to(exampleActivateTxtEl.value, { x: -10, opacity: 1, duration: 0.5 });
    tl.to(exampleActivateTxtEl.value, { x: 0, opacity: 0, duration: 0.5 });
    uAniInExample4Value.value = 1;
  },
  deactivateCallback: () => {
    uAniInExample4Value.value = 0;
  },
};
</script>

<style lang="scss" scoped>
.examples-box {
  @include box;
  .box-heading {
    color: transparent;
  }
}

.box-heading {
  padding: 8px var(--cell-padding) 0;
}

.heading-example {
  padding-bottom: 12px;
}

// a row of cells split by vertical lines
.examples-row {
  @include line-top;
  display: flex;
}

.example-wrapper {
  box-sizing: border-box;
  width: 50%;
  min-width: 0;
  padding: var(--cell-padding);
  & + & {
    @include line-left;
  }
  &.sm {
    width: calc(100% / 3);
  }
  // these cells move on scroll (scroll speed, fix to parent): the row draws
  // their lines instead, so the lines stay in place
  &.sm + &.sm {
    border-left: none;
  }
  img {
    max-width: 100%;
  }
}

.example-row-second .examples-row {
  background:
    linear-gradient(var(--line-color), var(--line-color)) calc(100% / 3) 0 / 1px
      100% no-repeat,
    linear-gradient(var(--line-color), var(--line-color)) calc(200% / 3) 0 / 1px
      100% no-repeat;
}

.example-row-second,
.example-row-msdf,
.example-row-gltf {
  @include line-top;
}

// title | description
.example-head {
  display: grid;
  grid-template-columns: 1fr 2fr;
  @include respond-width($w-s) {
    grid-template-columns: 1fr;
  }
  .heading-example {
    padding: var(--cell-padding);
  }
}

.example-description {
  @include line-left;
  max-width: 720px;
  padding: var(--cell-padding);
  @include respond-width($w-s) {
    @include line-top;
    border-left: none;
  }
}

.example-txt {
  padding-bottom: 12px;
  position: relative;
}

.fixed-scroll-example {
  height: 1000px;
}

.scroll-speed-ani {
  position: absolute;
  bottom: 2px;
  left: 0;
  border-bottom: 5px solid var(--light-color);
}

// example | code snippet, stacked on mobile
.example-side-row {
  @include line-top;
  display: flex;
  @include respond-width($w-s) {
    flex-direction: column;
  }
}

.msdf-example {
  flex: 1 1 auto;
  min-width: 0;
  padding: var(--cell-padding);
  overflow: hidden;
  @include respond-width($w-s) {
    text-align: center;
  }
}

.example-side-code {
  @include line-left;
  box-sizing: border-box;
  flex: 0 0 calc(100% / 3);
  min-width: 0;
  padding: var(--cell-padding);
  @include respond-width($w-s) {
    @include line-top;
    flex: 0 0 auto;
    border-left: none;
  }
}

.gltf-example {
  flex: 1 1 auto;
  display: flex;
  justify-content: center;
  align-items: center;
  padding: var(--cell-padding);
}

.model-box {
  width: 520px;
  height: 520px;
  @include respond-width($w-m-s) {
    width: 340px;
    height: 340px;
  }
  @include respond-width($w-xs) {
    width: 260px;
    height: 260px;
  }
}

.msdf-example-text {
  @include header-font;
  display: inline-block;
  font-size: 420px;
  line-height: 95%;
  @include respond-width($w-m) {
    font-size: 340px;
  }
  @include respond-width($w-m-s) {
    font-size: 280px;
  }
  @include respond-width($w-s) {
    font-size: 300px;
  }
  @include respond-width($w-xs) {
    font-size: 145px;
  }
}

// hover state: outlined dot, filled while hovered
.hover-dot {
  position: relative;
  top: 2px;
  display: inline-block;
  width: 0.45em;
  height: 0.45em;
  margin: 0 0.05em;
  border: 1px solid currentColor;
  border-radius: 50%;
  vertical-align: 0.1em;
  transition: background-color 0.2s ease;
  &.active {
    background-color: currentColor;
  }
}

.example-activate-txt {
  //color: var(--light-color);
  opacity: 0;
  position: absolute;
  font-weight: bold;
  bottom: 10px;
  right: 0;
}
</style>
