"use strict";
const common_vendor = require("../../common/vendor.js");
const common_assets = require("../../common/assets.js");
const store_index = require("../../store/index.js");
if (!Array) {
  const _component_uni_nav_bar = common_vendor.resolveComponent("uni-nav-bar");
  const _component_uni_section = common_vendor.resolveComponent("uni-section");
  const _component_uni_grid_item = common_vendor.resolveComponent("uni-grid-item");
  const _component_uni_grid = common_vendor.resolveComponent("uni-grid");
  const _component_uni_card = common_vendor.resolveComponent("uni-card");
  const _easycom_footer_bar2 = common_vendor.resolveComponent("footer-bar");
  (_component_uni_nav_bar + _component_uni_section + _component_uni_grid_item + _component_uni_grid + _component_uni_card + _easycom_footer_bar2)();
}
const _easycom_footer_bar = () => "../../components/footer-bar/footer-bar.js";
if (!Math) {
  _easycom_footer_bar();
}
const _sfc_main = {
  __name: "UserCenter",
  setup(__props) {
    const commonStore = store_index.useCommonStore();
    const defaultHeadImage = common_vendor.ref(common_assets.userInfoIcon);
    common_vendor.computed(() => commonStore.Token);
    const UserInfo = common_vendor.computed(() => commonStore.UserInfo);
    common_vendor.computed(() => commonStore.RoleType);
    common_vendor.computed(() => commonStore.UserId);
    common_vendor.onLoad(() => {
      if (commonStore.CheckIsLogin()) {
        setTimeout(() => {
          getUserInfo();
        }, 100);
      }
    });
    const getUserInfo = async () => {
      await commonStore.GetInfo();
    };
    const logout = () => {
      commonStore.Logout();
    };
    const navigateTo = (url) => {
      common_vendor.index.navigateTo({
        url
      });
    };
    return (_ctx, _cache) => {
      return common_vendor.e({
        a: common_vendor.p({
          dark: true,
          fixed: true,
          shadow: true,
          ["background-color"]: "var(--primary-color)",
          ["status-bar"]: true,
          title: "个人中心"
        }),
        b: UserInfo.value.ImageUrls || defaultHeadImage.value,
        c: common_vendor.t(UserInfo.value.Name),
        d: common_vendor.t(UserInfo.value.RoleTypeFormat),
        e: UserInfo.value.OpenId
      }, UserInfo.value.OpenId ? {} : {}, {
        f: common_vendor.o(($event) => navigateTo("/pages/Front/UserInfoEdit"), "d7"),
        g: common_vendor.p({
          title: "常用功能",
          ["sub-title"]: " ",
          type: "line",
          titleFontSize: 28
        }),
        h: common_vendor.unref(common_assets.UserInfoIcon),
        i: common_vendor.o(($event) => navigateTo("/pages/Front/UserInfoEdit"), "e4"),
        j: common_vendor.unref(common_assets.PasswordEditIcon),
        k: common_vendor.o(($event) => navigateTo("/pages/Front/PasswordEdit"), "70"),
        l: common_vendor.unref(common_assets.PasswordEditIcon),
        m: common_vendor.o(($event) => navigateTo("/pages/Front/TestInfoDetail"), "e2"),
        n: common_vendor.unref(common_assets.WeChatBindIcon),
        o: common_vendor.o(($event) => navigateTo("/pages/Front/WeChatBind"), "2f"),
        p: common_vendor.p({
          column: 3,
          square: true,
          showBorder: false
        }),
        q: common_vendor.p({
          ["is-shadow"]: false,
          ["is-full"]: true,
          margin: "0",
          padding: "0",
          spacing: "0"
        }),
        r: common_vendor.o(logout, "49")
      });
    };
  }
};
const MiniProgramPage = /* @__PURE__ */ common_vendor._export_sfc(_sfc_main, [["__scopeId", "data-v-937a22e8"]]);
wx.createPage(MiniProgramPage);
//# sourceMappingURL=../../../.sourcemap/mp-weixin/pages/Front/UserCenter.js.map
