<template>
  <!-- <header :class="['header', { fixed: isFixed}]">
    <div class="container flex justify-between items-center gap-4 py-[45px]">
      <a href="https://zet-mobile.com/">
        <img src="/img/logo.svg" alt="Logo">
      </a>
      <div class="flex">
        <div class="page " v-for="(page, index) in pages" :key="index"
        @click="clickPage(page)">
          {{ page.name }}
        </div>
      </div>
      <div></div>
    </div>
  </header> -->
  <header>
    <div class="container py-[30px] flex justify-between gap-4 items-center">
      <a href="https://zet-mobile.com/">
        <img src="/img/logo.svg" alt="Logo">
      </a>
      <div class="flex gap-[30px]">
        <p v-for="page in pages" class="page font-bold cursor-pointer">
          {{ page.name }}
        </p>
      </div>
    </div>
  </header>
</template>
<script setup lang="ts">
import pageInterface from '@/interfaces/page/page'
import { ref, onMounted, onUnmounted } from 'vue';
defineOptions({
  name: 'HeaderComponent'
})
const isFixed = ref(false);
const pages = [
  {
    id: 'tariffs',
    name: 'Тарифы'
  },
  {
    id: 'internet',
    name: 'Условия'
  },
  {
    id: 'internet',
    name: 'Контакты'
  },
]


const handleScroll = () => {
  isFixed.value = window.scrollY > 200;
};

onMounted(() => {
  window.addEventListener('scroll', handleScroll);
});

onUnmounted(() => {
  window.removeEventListener('scroll', handleScroll);
});
const emit = defineEmits<{
  (e: 'clickPage', value: pageInterface): void
}>()

const clickPage = (page: pageInterface) => {
  emit('clickPage', page)
}
</script>
<style scoped>
header {
  font-family: 'Jeko', sans-serif;
}
.page {
  position: relative;
}

.page:hover::after {
  content: '•'; 
  position: absolute;
  bottom: -10px;
  left: 50%;
  transform: translateX(-50%);
  width: 4px;
  height: 4px;
  border: 1px solid white;
  border-radius: 50%;
  color: black;
}

/* .header {
  position: relative;
  width: 100%;
  transition: all 0.5s ease;
  background-color: #202020;
  z-index: 1000;
}
.header.fixed {
  position: fixed; 
  top: 0;
}
.page {
  cursor: pointer;
  font-weight: 500;
}
.page:not(:first-child):not(:last-child) {
  padding: 0 23px;
}
.page:not(:last-child) {
  border-right: 1px solid #9A9A9A80;
}
.page:first-child {
  padding-right: 23px;
}
.page:last-child {
  padding-left: 23px;
} */
</style>