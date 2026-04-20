"use strict";
Object.defineProperty(exports, Symbol.toStringTag, { value: "Module" });
const common_vendor = require("./common/vendor.js");
const store_index = require("./store/index.js");
if (!Math) {
  "./pages/Front/Index.js";
  "./pages/Front/Login.js";
  "./pages/Front/Register.js";
  "./pages/Front/ForgetPassword.js";
  "./pages/Front/UserCenter.js";
  "./pages/Front/PasswordEdit.js";
  "./pages/Front/UserInfoEdit.js";
}
const _sfc_main = {
  onLaunch() {
    const commonStore = store_index.useCommonStore();
    if (commonStore.Token) {
      commonStore.GetInfo();
    }
    common_vendor.index.__f__("log", "at App.vue:12", "App 启动成功");
  },
  onShow() {
    common_vendor.index.__f__("log", "at App.vue:15", "App 显示");
  },
  onHide() {
    common_vendor.index.__f__("log", "at App.vue:18", "App 隐藏");
  }
};
const app = common_vendor.createSSRApp(_sfc_main);
app.config.warnHandler = (msg, vm, trace) => {
};
app.use(common_vendor.createPinia());
function createApp() {
  return {
    app,
    Pinia: common_vendor.Pinia
    // 此处必须将 Pinia
  };
}
createApp().app.mount("#app");
exports.createApp = createApp;
//# sourceMappingURL=../.sourcemap/mp-weixin/app.js.map
