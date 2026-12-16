<template>
  <div class="playground-section">
    <Container additional-class="playground-box">
      <h2 class="heading-2 box-heading playground-title">
        <CanvasHeadline text="PLAYGROUND" />
      </h2>

      <div class="playground-row">
        <p class="playground-summary body-m">
          More examples and experiments, each on its own page.
        </p>

        <NuxtLink class="playground-btn body-m" to="/playground">
          Enter playground
        </NuxtLink>
      </div>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import CanvasHeadline from "~/components/common/CanvasHeadline.vue";
</script>

<style lang="scss" scoped>
.playground-section {
  position: relative;
}

.playground-box {
  @include box;
  overflow: hidden;
  color: var(--light-color);
}

.box-heading {
  padding: 8px var(--cell-padding) 0;
}

.playground-title {
  color: var(--light-color);
}

// summary | button
.playground-row {
  @include line-top;
  display: grid;
  grid-template-columns: 2fr 1fr;
  @include respond-width($w-xs) {
    grid-template-columns: 1fr;
  }
}

.playground-summary {
  padding: var(--cell-padding);
  color: var(--light-color);
}

.playground-btn {
  @include line-left;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: var(--cell-padding);
  text-decoration: none;
  color: var(--light-color);
  transition: background-color 0.25s ease;
  @include respond-width($w-xs) {
    @include line-top;
    border-left: none;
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
</style>
