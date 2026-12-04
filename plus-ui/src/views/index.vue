<script setup lang="ts">
// 单壳方案：登录后默认进入业务工作台，RuoYi 原控制台已归档至 /tmp/ruoyi-original-index.vue。
import { onMounted } from 'vue';
import { useRouter } from 'vue-router';
const router = useRouter();
onMounted(() => router.replace('/pathology/workbench'));
</script>

<template><div /></template>
