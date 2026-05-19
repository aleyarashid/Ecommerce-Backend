

<template>
<!-- Sideb Nav Bar -->
  <div class="flex h-screen">
    <SideNavBar />
    <!-- Main Content -->
    <slot />
  </div>
</template>
<script setup>
 import SideNavBar from '@/Pages/Layouts/SideNavBar.vue';
</script>
<style scoped>

</style>