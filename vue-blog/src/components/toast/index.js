import { createApp, h, reactive } from "vue";
import ToastComponent from "./Toast.vue";
import vuetify from "../../plugins/vuetify";

const Toast = {};

let instance = null;

Toast.install = function (app) {
  const state = reactive({
    show: false,
    message: "",
    type: "normal",
  });

  const container = document.createElement("div");
  document.body.appendChild(container);

  // Create a wrapper to mount the toast
  const Wrapper = {
    render() {
      return h(ToastComponent, {
        show: state.show,
        message: state.message,
        type: state.type,
      });
    },
  };

  const appInstance = createApp(Wrapper);
  appInstance.use(vuetify);
  appInstance.mount(container);

  app.config.globalProperties.$toast = (options, duration = 2000) => {
    state.message = options.message;
    state.type = options.type;
    state.show = true;

    setTimeout(() => {
      state.show = false;
    }, duration);
  };
};

export default Toast;
