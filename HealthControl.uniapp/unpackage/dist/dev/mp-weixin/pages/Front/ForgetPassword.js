"use strict";
const common_vendor = require("../../common/vendor.js");
const common_assets = require("../../common/assets.js");
const utils_http = require("../../utils/http.js");
const _sfc_main = {
  __name: "ForgetPassword",
  setup(__props) {
    const formData = common_vendor.ref({
      UserName: "",
      Password: "",
      PhoneNumber: ""
    });
    const resetPassword = async () => {
      if (!formData.value.UserName) {
        common_vendor.index.showToast({
          title: "请输入账户",
          icon: "none"
        });
        return;
      }
      if (!formData.value.PhoneNumber) {
        common_vendor.index.showToast({
          title: "请输入手机号",
          icon: "none"
        });
        return;
      }
      if (!formData.value.Password) {
        common_vendor.index.showToast({
          title: "请输入密码",
          icon: "none"
        });
        return;
      }
      const { Data, Success } = await utils_http.Post("/User/ForgetPassword", formData.value);
      if (Success) {
        common_vendor.index.showToast({
          title: "密码重置成功",
          icon: "success"
        });
        common_vendor.index.redirectTo({
          url: "/pages/Front/Login"
        });
      }
    };
    const toLogin = () => {
      common_vendor.index.redirectTo({
        url: "/pages/Front/Login"
      });
    };
    return (_ctx, _cache) => {
      return {
        a: common_assets._imports_0$1,
        b: formData.value.UserName,
        c: common_vendor.o(($event) => formData.value.UserName = $event.detail.value, "15"),
        d: formData.value.PhoneNumber,
        e: common_vendor.o(($event) => formData.value.PhoneNumber = $event.detail.value, "be"),
        f: formData.value.Password,
        g: common_vendor.o(($event) => formData.value.Password = $event.detail.value, "c7"),
        h: common_vendor.o(resetPassword, "33"),
        i: common_vendor.o(toLogin, "95")
      };
    };
  }
};
wx.createPage(_sfc_main);
//# sourceMappingURL=../../../.sourcemap/mp-weixin/pages/Front/ForgetPassword.js.map
