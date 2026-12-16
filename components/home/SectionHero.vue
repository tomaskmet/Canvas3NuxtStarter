<template>
  <div ref="heroRef" class="hero-section-wrapper">
    <Container additional-class="hero-section">
      <h1 class="heading-display hero-title" aria-label="Canvas3">
        <span
          v-canvas3-text="{ shaderName: 'textBlur', uniforms: titleUniforms }"
          class="hero-title-text"
          >CANVAS3</span
        >
      </h1>

      <div class="hero-bar hero-animate">
        <p class="hero-summary body-m">
          Canvas3 is a Nuxt module for WebGL animation. Add scroll, hover and
          image effects to any page — and keep your content in Sanity.
        </p>
        <code class="hero-install-cmd">{{ installCommand }}</code>
        <button
          type="button"
          class="hero-install-copy body-m"
          :aria-label="copied ? 'Copied' : 'Copy install command'"
          @click="copyInstall"
        >
          {{ copied ? "Copied" : "Copy" }}
        </button>
      </div>

      <div class="hero-actions">
        <!--        <button-->
        <!--          type="button"-->
        <!--          class="hero-btn hero-btn-primary"-->
        <!--          @click="goToSection('about')"-->
        <!--        >-->
        <!--          Get started-->
        <!--        </button>-->
        <!--        <button-->
        <!--          type="button"-->
        <!--          class="hero-btn hero-btn-secondary"-->
        <!--          @click="goToSection('examples')"-->
        <!--        >-->
        <!--          See examples-->
        <!--        </button>-->
      </div>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import gsap from "gsap";
import { pageTransition } from "~/utils/animations/pageTransition";

const installCommand = "npm i @canvas3/nuxt three gsap";

const heroRef = ref<HTMLElement | null>(null);
const navigationStore = useNavigationStore();

// const goToSection = (sectionId: string) => {
//   Canvas3.scrollToElBySelector(
//     `.page-section[data-nav-id="${sectionId}"]`,
//     0.75,
//   );
// };

const copied = ref(false);
let copiedTimeout: ReturnType<typeof setTimeout> | undefined;

const copyInstall = async () => {
  try {
    await navigator.clipboard.writeText(installCommand);
    copied.value = true;
    clearTimeout(copiedTimeout);
    copiedTimeout = setTimeout(() => (copied.value = false), 1500);
  } catch {
    // clipboard unavailable (insecure context) – user can still select the text
  }
};

const titleIn = ref(false);
let titleTimeout: ReturnType<typeof setTimeout> | undefined;
const titleUniforms = computed(() => ({
  uAniInText: {
    value: titleIn.value ? 1 : 0,
    duration: 2,
    ease: "power1.out",
  },
}));

const heroSectionAnimation = () => {
  const delay = navigationStore.webFirstLoadDone
    ? pageTransition.setup.duration * 2.5
    : 0.1;

  titleTimeout = setTimeout(() => {
    titleIn.value = true;
  }, delay * 1000);

  const els = heroRef.value?.querySelectorAll(".hero-animate");
  if (!els?.length) return;

  gsap.from(els, {
    opacity: 0,
    y: 24,
    duration: 0.8,
    ease: "power3.out",
    stagger: 0.08,
    delay,
  });
};

onMounted(() => {
  heroSectionAnimation();
});

onBeforeUnmount(() => {
  clearTimeout(copiedTimeout);
  clearTimeout(titleTimeout);
});
</script>

<style lang="scss" scoped>
.hero-section-wrapper {
  position: relative;
}

.hero-section {
  // the hero title (.heading-display) is sized in cqw of this box, so it always fits it
  container-type: inline-size;
  display: flex;
  flex-direction: column;
  // clear the fixed navigation, until the side gutter is wider than it
  margin-top: 170px;
  color: var(--light-color);
  @media (min-width: 1500px) {
    margin-top: 24px;
  }
}

.hero-title {
  color: var(--light-color);
  text-align: center;
  white-space: nowrap;
}

// the MSDF mesh draws the glyphs; the HTML text stays transparent but selectable
// (transparent from the start, so it never flashes before the mesh is added)
.hero-title-text {
  display: inline-block;
  color: transparent;
  // no mesh (Canvas3 disabled / reduced motion): show the HTML text
  &.reduced-motion {
    color: inherit;
  }
}

// summary | install command | copy, one bordered row
.hero-bar {
  @include box;
  overflow: hidden;
  display: grid;
  grid-template-columns: 2fr 1.5fr 1fr;
  margin-top: 24px;
  @include respond-width($w-s) {
    grid-template-columns: 1fr auto;
  }
}

.hero-summary {
  max-width: 480px;
  padding: var(--cell-padding);
  color: var(--light-color);
  @include respond-width($w-s) {
    grid-column: 1 / -1;
    max-width: none;
  }
}

.hero-install-cmd {
  @include mono-font;
  @include line-left;
  display: flex;
  align-items: center;
  min-width: 0;
  padding: var(--cell-padding);
  overflow-x: auto;
  white-space: nowrap;
  font-size: 13px;
  color: var(--light-color);
  user-select: all;
  @include respond-width($w-s) {
    @include line-top;
    border-left: none;
  }
}

.hero-install-copy {
  @include line-left;
  padding: var(--cell-padding);
  color: var(--light-color);
  background-color: transparent;
  border-top: none;
  border-right: none;
  border-bottom: none;
  cursor: pointer;
  transition: background-color 0.2s ease;
  @include respond-width($w-s) {
    @include line-top;
  }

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

.hero-actions:empty {
  display: none;
}
</style>
