"use strict";
const common_vendor = require("../../common/vendor.js");
const common_assets = require("../../common/assets.js");
const store_index = require("../../store/index.js");
const utils_http = require("../../utils/http.js");
if (!Array) {
  const _component_uni_data_checkbox = common_vendor.resolveComponent("uni-data-checkbox");
  _component_uni_data_checkbox();
}
const _sfc_main = {
  __name: "Login",
  setup(__props) {
    const formData = common_vendor.ref({
      UserName: "",
      Password: "",
      RoleType: "2"
    });
    const RoleTypeList = common_vendor.ref([]);
    const commonStore = store_index.useCommonStore();
    const GetLoginCode = () => {
      return new Promise((resolve) => {
        common_vendor.index.login({
          provider: "weixin",
          success: (res) => {
            resolve(res.code);
          }
        });
      });
    };
    const GetRoleTypeListApi = async () => {
      const { Data: { Items } } = await utils_http.Post("/Select/RoleType");
      RoleTypeList.value = Items.filter((item) => item.Code != 1).map((item) => ({
        text: item.Name,
        value: item.Code
      }));
    };
    const Login = async () => {
      if (!formData.value.UserName) {
        common_vendor.index.showToast({
          title: "请输入账户",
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
      const { Data, Success } = await commonStore.Login(formData.value);
      if (Success) {
        await commonStore.GetInfo();
        common_vendor.index.reLaunch({
          url: "/pages/Front/Index"
        });
      }
    };
    const ForgetPassword = () => {
      common_vendor.index.redirectTo({
        url: "/pages/Front/ForgetPassword"
      });
    };
    const Reg = () => {
      common_vendor.index.redirectTo({
        url: "/pages/Front/Register"
      });
    };
    const otherLogin = async (type) => {
      if (type == 0) {
        common_vendor.index.showLoading({
          title: "正在登录中~"
        });
        let WxCode = null;
        await GetLoginCode().then((code) => {
          WxCode = code;
        });
        const { Data, Success } = await commonStore.Login({
          WxCode
        });
        common_vendor.index.hideLoading();
        if (Success) {
          await commonStore.GetInfo();
          common_vendor.index.reLaunch({
            url: "/pages/Front/Index"
          });
        }
      } else {
        common_vendor.index.$comm.ShowToast("该方式还未实现,尽情期待！");
      }
    };
    common_vendor.onLoad(() => {
      GetRoleTypeListApi();
    });
    return (_ctx, _cache) => {
      return {
        a: common_assets._imports_0,
        b: formData.value.UserName,
        c: common_vendor.o(($event) => formData.value.UserName = $event.detail.value, "4e"),
        d: formData.value.Password,
        e: common_vendor.o(($event) => formData.value.Password = $event.detail.value, "98"),
        f: common_vendor.o(($event) => formData.value.RoleType = $event, "99"),
        g: common_vendor.p({
          localdata: RoleTypeList.value,
          modelValue: formData.value.RoleType
        }),
        h: common_vendor.o(Login, "ed"),
        i: common_vendor.o(ForgetPassword, "27"),
        j: common_vendor.o(Reg, "b8"),
        k: common_assets.WeChatBindIcon,
        l: common_vendor.o(($event) => otherLogin(0), "09")
      };
    };
  }
};
wx.createPage(_sfc_main);
//# sourceMappingURL=../../../.sourcemap/mp-weixin/pages/Front/Login.js.map
