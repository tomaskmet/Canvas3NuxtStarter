<template>
  <div class="playground-page">
    <nuxt-link to="/" class="play-back">&larr; Back</nuxt-link>

    <div class="play-container">
      <header class="play-header">
        <h1 class="heading-2 play-headline">
          <CanvasHeadline text="PLAYGROUND" />
        </h1>
        <p class="play-intro">
          Examples and experiments built with Canvas3. Each demo opens on its
          own page.
        </p>
      </header>

      <div class="play-grid">
        <nuxt-link
          v-for="link in playgroundLinks"
          :key="link.href"
          class="play-card"
          :to="link.href"
          target="_blank"
          @mouseenter="link.hovered = true"
          @mouseleave="link.hovered = false"
          @focus="link.hovered = true"
          @blur="link.hovered = false"
        >
          <div class="play-card-media">
            <img
              v-canvas3-image="{
                uniforms: cardUniforms(link),
                shaderName: 'example0',
              }"
              :src="link.image"
              alt=""
              class="play-card-image"
            />
          </div>
          <h2 class="play-card-title">{{ link.title }}</h2>
          <p class="play-card-description">{{ link.description }}</p>
        </nuxt-link>
      </div>
    </div>
  </div>
</template>
<script setup lang="ts">
import * as THREE from "three";
import { pageTransition } from "~/utils/animations/pageTransition";
import { useAnimationAssets } from "~/stores/animationAssets";
import CanvasHeadline from "~/components/common/CanvasHeadline.vue";

useSeoMeta({
  title: "Canvas3 - Playground - Tomas Kmet - Creative web developer",
  ogTitle: "Canvas3 - Playground - Tomas Kmet - Creative web developer",
  description: "Canvas3 - Playground - Tomas Kmet - Creative web developer",
  ogDescription: "Canvas3 - Playground - Tomas Kmet - Creative web developer",
});

type PlaygroundLink = {
  href: string;
  title: string;
  description: string;
  image: string;
  hovered: boolean;
};

const navigationStore = useNavigationStore();
const animationAssets = useAnimationAssets();

// false: images are revealed from black (example0 uTransition 0 -> 1)
const imagesAniIn = ref(false);
// card image -> its own texture, used as the hover wipe's second image
const cardTextures = shallowReactive(new Map<string, THREE.Texture>());

const playgroundLinks = reactive<PlaygroundLink[]>([
  {
    href: "/playground/eth-blocks",
    title: "Ethereum blocks",
    description:
      "Live blockchain listener: new blocks appear as they are mined.",
    image: "/images/new/10.webp",
    hovered: false,
  },
  {
    href: "/playground/scroll-performance",
    title: "Scroll performance",
    description: "Scroll speed sections and shaders.",
    image: "/images/new/11.webp",
    hovered: false,
  },
  {
    href: "/playground/gltf-model",
    title: "GLTF model",
    description: "3D model with a scroll storyline.",
    image: "/images/new/12.webp",
    hovered: false,
  },
  {
    href: "/playground/msdf-font",
    title: "MSDF font",
    description: "MSDF text rendering and animation.",
    image: "/images/new/13.webp",
    hovered: false,
  },
  // gallery layout demo hidden in Phase 1
  // {
  //   href: "/playground/gallery-layout",
  //   title: "Gallery layout",
  //   description: "Gallery layout case study.",
  //   image: "/images/05.webp",
  //   hovered: false,
  // },
]);

// Same shader and uniforms as the home "Add shader uniforms" hover example.
// Before the reveal the second image is black, so 0 -> 1 fades the image in;
// after it, the second image is the card's own texture, so hover (1 -> 0)
// runs the noise-mask wipe and settles back on the same image.
const cardUniforms = (link: PlaygroundLink) => {
  const ownTexture = cardTextures.get(link.image);
  const hoverReady = imagesAniIn.value && !!ownTexture;
  return {
    uTransition: {
      value: imagesAniIn.value ? (hoverReady && link.hovered ? 0 : 1) : 0,
      duration: imagesAniIn.value && !link.hovered ? 0.6 : 0.5,
      ease: "linear",
    },
    uTextureMaskNoise: { value: animationAssets.getTextureMaskNoise() },
    uTexturePrevious: {
      value: hoverReady ? ownTexture : animationAssets.getTextureDefaultBlack(),
    },
  };
};

const loadCardTextures = async () => {
  const loader = new THREE.TextureLoader();
  await Promise.all(
    playgroundLinks.map(async (link) => {
      const texture = await loader.loadAsync(link.image).catch(() => null);
      if (texture) cardTextures.set(link.image, texture);
    }),
  );
};

let aniInTimeout: ReturnType<typeof setTimeout> | undefined;

onMounted(() => {
  loadCardTextures();

  const timeDelay = navigationStore.webFirstLoadDone
    ? pageTransition.setup.duration * 2500
    : 100;

  aniInTimeout = setTimeout(() => {
    imagesAniIn.value = true;
  }, timeDelay);
});

onBeforeUnmount(() => {
  clearTimeout(aniInTimeout);
  cardTextures.forEach((texture) => texture.dispose());
});
</script>
<style lang="scss" scoped>
.play-back {
  @include body-font;
  position: fixed;
  top: 20px;
  left: 20px;
  z-index: 10;
  font-size: 14px;
  color: inherit;
  text-decoration: none;
}

.play-container {
  max-width: 1280px;
  margin: 0 auto;
  padding: 217px 40px 160px;
  box-sizing: content-box;
  @include respond-width($w-s) {
    padding: 140px 20px 100px;
  }
}

.play-header {
  padding-bottom: 64px;
  @include respond-width($w-s) {
    padding-bottom: 48px;
  }
}

.play-headline {
  color: var(--light-color);
}

.play-intro {
  @include body-font;
  max-width: 680px;
  margin-top: 28px;
  font-size: 18px;
  line-height: 150%;
  color: color-mix(in srgb, var(--light-color) 65%, var(--dark-color));
  @include respond-width($w-s) {
    font-size: 16px;
  }
}

.play-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  column-gap: 32px;
  row-gap: 48px;
  @include respond-width($w-s) {
    grid-template-columns: 1fr;
    row-gap: 40px;
  }
}

.play-card {
  display: block;
  color: inherit;
  text-decoration: none;

  &:focus-visible {
    outline: 2px solid var(--light-color);
    outline-offset: 6px;
  }
}

.play-card-media {
  position: relative;
  aspect-ratio: 624 / 400;
  overflow: hidden;
}

// the WebGL mesh takes this element's size; example0 covers the texture into it
.play-card-image {
  display: block;
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.play-card-title {
  @include header-font;
  font-size: 44px;
  line-height: 100%;
  padding-top: 20px;
  @include respond-width($w-xs) {
    font-size: 36px;
  }
}

.play-card-description {
  @include body-font;
  font-size: 16px;
  line-height: 24px;
  padding-top: 12px;
  color: color-mix(in srgb, var(--light-color) 65%, var(--dark-color));
}
</style>
