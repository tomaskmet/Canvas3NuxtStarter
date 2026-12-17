<template>
  <div ref="contactRef" class="contact-section">
    <Container additional-class="contact-box">
      <h2 class="heading-1 box-heading contact-title" aria-label="Get in touch">
        <CanvasHeadline text="GET" :active-range="0.99" />
        <CanvasHeadline
          text="IN"
          :active-range="0.99"
          :delay="0.15"
          class="contact-title-word"
        />
        <CanvasHeadline
          text="TOUCH"
          :active-range="0.99"
          :delay="0.3"
          class="contact-title-word"
        />
      </h2>

      <div
        v-canvas3-scroll-action="{
          activeRange: 0.85,
          activateOnce: true,
          activateCallback: contentAnimation,
        }"
        class="contact-content"
      >
        <p class="contact-summary body-m contact-animate">
          Need a website that moves? Book a call or send a request.
        </p>

        <div class="contact-links contact-animate">
          <a
            href="https://calendly.com/tomaskmet/meeting"
            target="_blank"
            rel="noopener"
            class="contact-link body-m"
          >
            Book a call
          </a>
          <a href="mailto:hello@tomaskmet.com" class="contact-link body-m">
            Send a request
          </a>
          <a
            href="https://www.instagram.com/kmettom"
            target="_blank"
            rel="noopener"
            class="contact-link contact-link-social body-s"
          >
            Instagram
          </a>
          <a
            href="https://www.linkedin.com/in/tomas-kmet/"
            target="_blank"
            rel="noopener"
            class="contact-link contact-link-social body-s"
          >
            LinkedIn
          </a>
        </div>
      </div>
    </Container>
  </div>
</template>

<script setup lang="ts">
import Container from "~/components/common/Container.vue";
import { gsap } from "gsap";
import CanvasHeadline from "~/components/common/CanvasHeadline.vue";

const contactRef = ref<HTMLElement | null>(null);

const contentAnimation = () => {
  const els = contactRef.value?.querySelectorAll(".contact-animate");
  if (!els?.length) return;

  gsap.fromTo(
    els,
    { opacity: 0, y: 24 },
    {
      opacity: 1,
      y: 0,
      duration: 0.8,
      ease: "power3.out",
      stagger: 0.08,
      delay: 0.5,
    },
  );
};
</script>

<style lang="scss" scoped>
.contact-section {
  position: relative;
  color: var(--light-color);
}

.contact-box {
  @include box;
  overflow: hidden;
}

.box-heading {
  padding: 8px var(--cell-padding) 0;
}

.contact-title {
  margin: 0;
  color: var(--light-color);
  white-space: nowrap;
}

.contact-title-word {
  padding-left: 0.1em;
}

.contact-animate {
  opacity: 0;
}

.contact-summary {
  @include line-top;
  padding: var(--cell-padding);
}

// book | request | socials, split by lines
.contact-links {
  @include line-top;
  display: grid;
  grid-template-columns: 2fr 2fr 1fr 1fr;
  @include respond-width($w-s) {
    grid-template-columns: 1fr 1fr;
  }
}

.contact-link {
  padding: var(--cell-padding);
  color: var(--light-color);
  text-decoration: none;
  transition: background-color 0.2s ease;
  & + & {
    @include line-left;
  }
  @include respond-width($w-s) {
    &:nth-child(3) {
      border-left: none;
    }
    &:nth-child(n + 3) {
      @include line-top;
    }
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

.contact-link-social {
  display: flex;
  align-items: center;
  //justify-content: center;
}
</style>
