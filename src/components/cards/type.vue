<template>
  <div class="type xl:h-[401px] p-4 lg:px-[44px] lg:py-[52px]">
    <div class="flex flex-col">
      <h3 class="text-2xl lg:text-[48px] lg:leading-[56px] text-center lg:text-start text-[#FF6F00] mb-1 font-black">
        {{ item.name }}
      </h3>
      <p class="text-[#9C9C9C] w-full xl:w-1/2 font-medium">
        {{ item.description }}
      </p>
    </div>
    <p class="text-lg">
      *110* стоимость пакета #
    </p>
    <img :class="positionImg" class="hidden xl:block rounded-[30px]" :src="item.img.src" :alt="item.img.alt">
  </div>
</template>
<script setup lang="ts">
interface inteerfaceType {
  id: number,
  name: string,
  description: string,
  img: {
    src: string,
    alt: string
  },
}
defineOptions({
  name: 'TypeCardComponent'
})
defineProps<{
  item: inteerfaceType,
  positionImg: string
}>()
</script>
<style scoped>
.type {
  overflow: hidden;
  position: relative;
  border-radius: 30px;
  background: #1C1C1C;
  z-index: 1;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}
.type::before {
  content: "";
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  border-radius: 30px;
  padding: 1px;
  background: linear-gradient(#7B7B7B, #000000);
  -webkit-mask: 
      linear-gradient(#fff 0 0) content-box, 
      linear-gradient(#fff 0 0);
  -webkit-mask-composite: destination-out;
  mask-composite: exclude;
  z-index: -1;
}
</style>