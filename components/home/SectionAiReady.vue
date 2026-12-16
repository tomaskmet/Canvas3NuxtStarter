<template>
  <div class="ai-ready-section">
    <Container additional-class="ai-ready-box">
      <div class="ai-ready-head">
        <h2 class="heading-2 box-heading">
          <!-- one headline per word: the MSDF font has no space glyph -->
          <CanvasHeadline text="AI" />
          <CanvasHeadline text="READY" :delay="0.15" class="headline-word" />
        </h2>
        <p class="ai-ready-intro body-s">
          Canvas3 ships a Claude Code plugin with a skill that teaches coding
          agents the setup, directives, shader uniforms and API.
        </p>
      </div>

      <div class="ai-ready-cards">
        <div class="ai-card ai-card-prompt">
          <p class="ai-card-label body-s">PROMPT</p>
          <p class="ai-card-prompt-text body-l">
            “Add a wave shader to the hero image that reveals it on scroll.”
          </p>
        </div>

        <div class="ai-card ai-card-code">
          <p class="ai-card-label body-s">CODE</p>
          <pre class="ai-card-code-text"><code>{{ codeExample }}</code></pre>
        </div>

        <div class="ai-card ai-card-result">
          <p class="ai-card-label body-s">LIVE RESULT</p>
          <div class="ai-card-result-media">
            <!-- same mesh as the first home example (example1 shader) -->
            <img
              v-canvas3-image="{
                shaderName: 'example1',
              }"
              :src="'/images/new/02.webp'"
              alt="building"
              class="ai-card-result-image"
            />
          </div>
        </div>
      </div>

      <div class="ai-install">
        <code class="ai-install-command">{{ installCommand }}</code>
        <button
          type="button"
          class="ai-install-copy body-m"
          :aria-label="copied ? 'Copied' : 'Copy install command'"
          @click="copyInstallCommand"
        >
          {{ copied ? "Copied" : "Copy" }}
        </button>
      </div>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import CanvasHeadline from "~/components/common/CanvasHeadline.vue";

const installCommand =
  "/plugin install canvas3-nuxt --marketplace kmettom/Canvas3Nuxt";

const codeExample = `<img
  v-canvas3-image="{
    shaderName: 'wave',
  }"
  src="/images/hero.jpg"
>`;

const copied = ref(false);
let copiedTimeout: ReturnType<typeof setTimeout> | undefined;

const copyInstallCommand = async () => {
  try {
    await navigator.clipboard.writeText(installCommand);
    copied.value = true;
    clearTimeout(copiedTimeout);
    copiedTimeout = setTimeout(() => (copied.value = false), 1500);
  } catch {
    // clipboard unavailable (insecure context) – user can still select the text
  }
};

onBeforeUnmount(() => clearTimeout(copiedTimeout));
</script>

<style lang="scss" scoped>
.ai-ready-section {
  position: relative;
}

.ai-ready-box {
  @include box;
  overflow: hidden;
}

.box-heading {
  padding: 8px var(--cell-padding) 0;
}

.headline-word {
  padding-left: 0.2em;
}

.ai-ready-intro {
  @include line-top;
  padding: var(--cell-padding);
  // keep the text narrow while the line spans the box
  padding-right: max(var(--cell-padding), calc(100% - 680px));
}

// prompt | code | live result, split by lines
.ai-ready-cards {
  @include line-top;
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  @include respond-width($w-s) {
    grid-template-columns: 1fr;
  }
}

.ai-card {
  display: flex;
  flex-direction: column;
  gap: 16px;
  min-width: 0;
  padding: var(--cell-padding);
  & + & {
    @include line-left;
    @include respond-width($w-s) {
      @include line-top;
      border-left: none;
    }
  }
}

.ai-card-prompt-text {
  max-width: 340px;
}

.ai-card-code-text {
  @include mono-font;
  margin: 0;
  font-size: 12px;
  line-height: 1.6;
  white-space: pre;
  overflow-x: auto;

  code {
    font: inherit;
  }
}

// the box the placeholder had; the image sits inset so the square mesh stays
// inside the rounded border
.ai-card-result-media {
  box-sizing: border-box;
  height: 160px;
  padding: 8px;
  border: 1px solid var(--line-color);
  border-radius: 10px;
}

// the WebGL mesh takes this element's size; example1 covers the texture into it
.ai-card-result-image {
  display: block;
  width: 100%;
  height: 100%;
  object-fit: cover;
}

// install command | copy
.ai-install {
  @include line-top;
  display: grid;
  grid-template-columns: 2fr 1fr;
}

.ai-install-command {
  @include mono-font;
  display: flex;
  align-items: center;
  min-width: 0;
  padding: var(--cell-padding);
  font-size: 13px;
  white-space: nowrap;
  overflow-x: auto;
  @include respond-width($w-xs) {
    font-size: 12px;
  }
}

.ai-install-copy {
  @include line-left;
  padding: var(--cell-padding);
  border-top: none;
  border-right: none;
  border-bottom: none;
  background: transparent;
  color: var(--light-color);
  cursor: pointer;
  transition: background-color 0.2s ease;

  &:hover {
    background-color: color-mix(
      in srgb,
      var(--light-color) 8%,
      var(--dark-color)
    );
  }

  &:focus-visible {
    outline: 2px solid var(--light-color);
    outline-offset: -4px;
  }
}
</style>
