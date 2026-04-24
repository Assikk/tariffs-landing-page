<template>
  <div class="card bg-[#0E0E0E] px-[30px] py-10 rounded-[20px] flex flex-col gap-[60px]">
    <h2 class="yellow_gradient font-bold text-[36px]">
      {{ price.title }}
    </h2>
    <div class="flex flex-col gap-[28px] font-bold uppercase">
      <div class="flex flex-col gap-[14px]">
        <p class="text-[24px]">
          {{ price.minuts }} мин
        </p>
        <p class="text-[#6C6C6C] text-[14px]">
          Внутри сети
        </p>
      </div>
      <div class="flex flex-col gap-[14px] font-bold">
        <p class="text-[24px] text-[#DF6100]">
          {{ price.minuts_all }} мин
        </p>
        <p class="uppercase text-[#6C6C6C] text-[14px]">
          По всей стране
        </p>
      </div>
      <div class="flex flex-col gap-[14px] font-bold">
        <p class="text-[24px]">
          {{ price.sms }} смс
        </p>
        <p class="uppercase text-[#6C6C6C] text-[14px]">
          Внутри сети
        </p>
      </div>
      <div class="flex flex-col gap-[14px] font-bold">
        <p class="text-[24px] text-[#00ABD6]">
          {{ price.gb }} гб
        </p>
        <p class="uppercase text-[#6C6C6C] text-[14px]">
          интернета
        </p>
      </div>
      
    </div>
    <div class="flex flex-col gap-[14px] font-bold">
      <p class="text-[24px]">
        {{ price.connection }}
      </p>
      <p class="text-[14px] text-[#6C6C6C]">
        USSD для подключения
      </p>
      
    </div>
    <button class="bg-[#DF6100] w-full rounded-full text-white font-bold text-[20px] p-6 uppercase">
      {{ price.price }} сомони
    </button>
  </div>
</template>
<script setup lang="ts">
interface interfacePrice {
  id: number,
  title: string,
  minuts: number,
  minuts_all: number,
  gb: number,
  connection: string,
  price: number,
  sms: number
}
defineOptions({
  name: 'PriceCardComponent'
})
defineProps<{
  price: interfacePrice
}>()
</script>
<style scoped>
.card {
  font-family: 'Unbounded', sans-serif;
  background-image: url('/img/z.png');
  background-size: contain;
  background-repeat: no-repeat;
}

</style>