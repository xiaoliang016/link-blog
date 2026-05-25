<template>
  <v-snackbar :model-value="show" @update:model-value="$emit('update:show', $event)" location="top" :timeout="2000" :color="color">
    <i :class="icon" style="margin-right: 10px;" />{{ message }}
  </v-snackbar>
</template>

<script>
export default {
  props: {
    show: {
      type: Boolean,
      default: false,
    },
    message: {
      type: String,
      default: "",
    },
    type: {
      type: String,
      default: "normal",
    },
  },
  computed: {
    color() {
      if (this.type === "error") return "#F56C6C";
      if (this.type === "success") return "#52C41A";
      return "#49b1f5";
    },
    icon() {
      if (this.type === "error") return "iconfont iconcuowu";
      if (this.type === "success") return "iconfont iconchenggong";
      return "";
    },
  },
};
</script>
