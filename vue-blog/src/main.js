import { createApp } from "vue";
import App from "./App.vue";
import router from "./router";
import store from "./store";
import vuetify from "./plugins/vuetify";
import "animate.css";
import "./assets/css/index.css";
import "./assets/css/iconfont.css";
import "./assets/css/markdown.css";
import config from "./assets/js/config";
import { vueBaberrage } from "vue-baberrage";
import axios from "axios";
import VueAxios from "vue-axios";
import InfiniteLoading from "vue-infinite-loading";
import "highlight.js/styles/atom-one-dark.css";
import Toast from "./components/toast/index";
import NProgress from "NProgress";
import "NProgress/nprogress.css";

const app = createApp(App);

app.config.errorHandler = (err) => {
  if (err?.message?.includes("reading 'type'")) return;
  console.error(err);
};

app.config.globalProperties.config = config;

// Vue 3 filters replaced with global methods
import moment from "moment";

function filterDate(value) {
  return moment(value).format("YYYY-MM-DD");
}
function filterHour(value) {
  return moment(value).format("HH:mm:ss");
}
function filterNum(value) {
  if (value >= 1000) {
    return (value / 1000).toFixed(1) + "k";
  }
  return value;
}
function filterYear(value) {
  return moment(value).format("YYYY");
}

app.config.globalProperties.$filters = {
  date: filterDate,
  hour: filterHour,
  num: filterNum,
  year: filterYear,
};

app.use(store);
app.use(router);
app.use(vuetify);
app.use(VueAxios, axios);
app.use(vueBaberrage);
app.component("InfiniteLoading", InfiniteLoading);
app.use(Toast);

app.mount("#app");

axios.interceptors.request.use((config) => {
  if (
    localStorage.getItem("login_request_token") &&
    config.url.indexOf("https://n.xlz122.cn") === -1
  ) {
    config.headers["token"] = localStorage.getItem("login_request_token");
  }
  return config;
});

router.beforeEach((to, from, next) => {
  NProgress.start();
  if (to.meta.title) {
    document.title = to.meta.title;
  }
  next();
});

router.afterEach(() => {
  window.scrollTo({
    top: 0,
    behavior: "instant",
  });
  NProgress.done();
});
