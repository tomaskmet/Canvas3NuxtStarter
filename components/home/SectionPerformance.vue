<template>
  <div class="performance-section">
    <Container additional-class="performance-box">
      <h2 class="heading-2 box-heading">
        <CanvasHeadline text="PERFORMANCE" />
      </h2>
      <p class="performance-intro body-s">
        One render loop, frame-rate independent easing, no wasted renders.
      </p>
      <div
        v-canvas3-scroll-action="{
          activeRange: 0.85,
          activateOnce: true,
          activateCallback: statsAniCallback,
        }"
        class="stats-row"
      >
        <div v-for="stat in stats" :key="stat.value" class="stat-card">
          <div class="stat-value heading-3">{{ stat.value }}</div>
          <p class="stat-label body-s">{{ stat.label }}</p>
        </div>
      </div>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import CanvasHeadline from "~/components/common/CanvasHeadline.vue";
import { gsap } from "gsap";
import type { ScrollActionBinding } from "@canvas3/nuxt";

const stats = [
  {
    value: "1",
    label: "requestAnimationFrame loop shared by scroll, meshes and GSAP",
  },
  {
    value: "120",
    label: "Hz — same easing feel at 30, 60 and 120 fps",
  },
  {
    value: "100",
    label: "Lighthouse for base setup",
  },
];

const statsAniCallback = (item: ScrollActionBinding) => {
  const cards = item.elNode?.querySelectorAll(".stat-card");
  if (!cards?.length) return;
  gsap.fromTo(
    cards,
    { y: 30, opacity: 0 },
    { y: 0, opacity: 1, duration: 0.5, stagger: 0.12, ease: "power2.out" },
  );
};
</script>

<style lang="scss" scoped>
.performance-section {
  position: relative;
}

.performance-box {
  @include box;
}

.box-heading {
  padding: 8px var(--cell-padding) 0;
}

.performance-intro {
  @include line-top;
  padding: var(--cell-padding);
}

// three stat cells split by lines
.stats-row {
  @include line-top;
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  @include respond-width($w-s) {
    grid-template-columns: 1fr;
  }
}

.stat-card {
  opacity: 0;
  padding: var(--cell-padding);
  & + & {
    @include line-left;
    @include respond-width($w-s) {
      @include line-top;
      border-left: none;
    }
  }
}

.stat-value {
  padding-bottom: 16px;
}

.stat-label {
  max-width: 260px;
}
</style>
