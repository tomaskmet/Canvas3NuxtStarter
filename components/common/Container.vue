<template>
  <div :class="['section-container', additionalClass]">
    <slot />
  </div>
</template>

<script lang="ts">
export default {
  props: {
    additionalClass: {
      type: String,
      default: "",
    },
  },
};
</script>

<style lang="scss" scoped>
.section-container {
  box-sizing: border-box;
  width: calc(100% - 48px);
  max-width: 1248px;
  margin: 56px auto;
  @include respond-width($w-xs) {
    width: calc(100% - 24px);
    margin: 32px auto;
  }
}
</style>
