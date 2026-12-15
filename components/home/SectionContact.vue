<template>
  <div ref="contactRef" class="contact-section">
    <Container additional-class="contact-inner">
      <h2 class="heading-1 contact-title" aria-label="Get in touch">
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
        <p class="contact-summary contact-animate">
          Need a website that moves? Book a call or send a request.
        </p>

        <div class="contact-actions contact-animate">
          <a
            href="https://calendly.com/tomaskmet/meeting"
            target="_blank"
            rel="noopener"
            class="contact-btn contact-btn-primary"
          >
            Book a call
          </a>
          <a
            href="mailto:hello@tomaskmet.com"
            class="contact-btn contact-btn-secondary"
          >
            Send a request
          </a>
        </div>

        <div class="contact-socials contact-animate">
          <a
            href="https://www.instagram.com/kmettom"
            target="_blank"
            rel="noopener"
            class="contact-social-link"
          >
            Instagram
          </a>
          <a
            href="https://www.linkedin.com/in/tomas-kmet/"
            target="_blank"
            rel="noopener"
            class="contact-social-link"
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

.contact-inner {
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 100%;
  text-align: center;
  box-sizing: border-box;
  @include respond-width($w-s) {
    padding: 100px 20px;
  }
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

.contact-content {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.contact-summary {
  @include body-font;
  max-width: 540px;
  margin-top: 48px;
  font-size: 18px;
  line-height: 150%;
  color: color-mix(in srgb, var(--light-color) 65%, var(--dark-color));
  @include respond-width($w-s) {
    margin-top: 32px;
    font-size: 16px;
  }
}

.contact-actions {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 18px;
  margin-top: 36px;
}

.contact-btn {
  @include body-font-bold;
  padding: 18px 32px;
  font-size: 17px;
  line-height: 1;
  text-decoration: none;
  border-radius: 999px;
  border: 1.5px solid var(--light-color);
  transition:
    background-color 0.25s ease,
    color 0.25s ease;

  &:focus-visible {
    outline: 2px solid var(--light-color);
    outline-offset: 3px;
  }
}

.contact-btn-primary {
  color: var(--dark-color);
  background-color: var(--light-color);

  &:hover {
    background-color: transparent;
    color: var(--light-color);
  }
}

.contact-socials {
  display: flex;
  justify-content: center;
  gap: 28px;
  margin-top: 40px;
}

.contact-social-link {
  @include body-font;
  font-size: 15px;
  line-height: 1;
  color: color-mix(in srgb, var(--light-color) 65%, var(--dark-color));
  text-decoration: none;
  transition: color 0.2s ease;

  &:hover {
    color: var(--light-color);
  }

  &:focus-visible {
    outline: 2px solid var(--light-color);
    outline-offset: 3px;
  }
}

.contact-btn-secondary {
  color: var(--light-color);
  background-color: transparent;

  &:hover {
    background-color: var(--light-color);
    color: var(--dark-color);
  }
}
</style>
