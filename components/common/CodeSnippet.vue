<template>
  <div class="code-container" :class="`theme-${theme}`">
    <pre class="code-pre"><code>{{ formatted }}</code></pre>
    <button
      type="button"
      class="code-copy"
      :aria-label="copied ? 'Copied' : 'Copy code'"
      @click="copy"
    >
      {{ copied ? "Copied" : "Copy" }}
    </button>
  </div>
</template>

<script setup lang="ts">
const props = withDefaults(
  defineProps<{
    code: string;
    tabSize?: number;
    theme?: "light" | "dark";
  }>(),
  { tabSize: 2, theme: "dark" },
);

const formatted = computed(() => {
  const lines = props.code
    .replace(/\r\n?/g, "\n")
    .replace(/\t/g, " ".repeat(props.tabSize))
    .split("\n")
    .map((line) => line.replace(/\s+$/, ""));

  while (lines.length && !lines[0]) lines.shift();
  while (lines.length && !lines[lines.length - 1]) lines.pop();

  const indent = Math.min(
    ...lines.filter(Boolean).map((line) => line.match(/^ */)![0].length),
  );

  return lines
    .map((line) => line.slice(Number.isFinite(indent) ? indent : 0))
    .join("\n");
});

const copied = ref(false);
let copiedTimeout: ReturnType<typeof setTimeout> | undefined;

const copy = async () => {
  try {
    await navigator.clipboard.writeText(formatted.value);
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
// sits inside a bordered cell: no box of its own, light text
.code-container {
  position: relative;
  box-sizing: border-box;
  width: 100%;
  margin: 8px 0 0;
  color: var(--light-color);
  --code-bg: var(--dark-color);
  --code-border: var(--line-color);
}

.code-pre {
  @include mono-font;
  margin: 0;
  overflow-x: auto;
  white-space: pre;
  tab-size: 2;
  font-size: 12px;
  line-height: 1.6;
  user-select: text;
  @include respond-width($w-m-s) {
    font-size: 11px;
  }

  code {
    font: inherit;
  }
}

.code-copy {
  position: absolute;
  top: 0;
  right: 0;
  padding: 2px 8px;
  font: inherit;
  font-size: 11px;
  color: var(--light-color);
  background: var(--code-bg);
  border: 1px solid var(--code-border);
  border-radius: 4px;
  cursor: pointer;
  opacity: 0;
  transition: opacity 0.2s;

  .code-container:hover &,
  &:focus-visible {
    opacity: 1;
  }
}
</style>
