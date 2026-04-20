"use strict";
const common_vendor = require("../../common/vendor.js");
const store_index = require("../../store/index.js");
const utils_http = require("../../utils/http.js");
if (!Array) {
  const _component_uni_nav_bar = common_vendor.resolveComponent("uni-nav-bar");
  const _component_uni_easyinput = common_vendor.resolveComponent("uni-easyinput");
  const _component_uni_forms_item = common_vendor.resolveComponent("uni-forms-item");
  const _component_uni_forms = common_vendor.resolveComponent("uni-forms");
  const _component_uni_section = common_vendor.resolveComponent("uni-section");
  (_component_uni_nav_bar + _component_uni_easyinput + _component_uni_forms_item + _component_uni_forms + _component_uni_section)();
}
const _sfc_main = {
  __name: "PasswordEdit",
  setup(__props) {
    const commonStore = store_index.useCommonStore();
    const editModalForm = common_vendor.ref(null);
    const formData = common_vendor.reactive({
      OrginPassword: "",
      NewPassword: "",
      TwoPassword: ""
    });
    const rules = {
      OrginPassword: {
        rules: [{
          required: true,
          errorMessage: "请输入原始密码"
        }]
      },
      NewPassword: {
        rules: [{
          required: true,
          errorMessage: "请输入新密码"
        }]
      },
      TwoPassword: {
        rules: [{
          required: true,
          errorMessage: "请再次输入新密码"
        }]
      }
    };
    common_vendor.computed(() => commonStore.Token);
    common_vendor.computed(() => commonStore.UserInfo);
    common_vendor.computed(() => commonStore.RoleType);
    const UserId = common_vendor.computed(() => commonStore.UserId);
    const goBack = () => {
      common_vendor.index.navigateBack();
    };
    const createOrEdit = async () => {
      editModalForm.value.validate().then(async (res) => {
        const updatedUserInfo = {
          Id: UserId.value,
          OrginPassword: formData.OrginPassword,
          Password: formData.TwoPassword
        };
        const { Success } = await utils_http.Post("/User/ChangePassword", updatedUserInfo);
        if (Success) {
          await commonStore.Logout();
        }
      });
    };
    return (_ctx, _cache) => {
      return {
        a: common_vendor.o(goBack, "6b"),
        b: common_vendor.p({
          dark: true,
          fixed: true,
          shadow: true,
          ["background-color"]: "var(--primary-color)",
          ["status-bar"]: true,
          ["left-icon"]: "left",
          ["left-text"]: "返回",
          title: "修改密码"
        }),
        c: common_vendor.o(($event) => formData.OrginPassword = $event, "4c"),
        d: common_vendor.p({
          type: "password",
          placeholder: "请输入原始密码",
          modelValue: formData.OrginPassword
        }),
        e: common_vendor.p({
          label: "原始密码",
          required: true,
          name: "OrginPassword"
        }),
        f: common_vendor.o(($event) => formData.NewPassword = $event, "f6"),
        g: common_vendor.p({
          type: "password",
          placeholder: "请输入新密码",
          modelValue: formData.NewPassword
        }),
        h: common_vendor.p({
          label: "新密码",
          required: true,
          name: "NewPassword"
        }),
        i: common_vendor.o(($event) => formData.TwoPassword = $event, "26"),
        j: common_vendor.p({
          type: "password",
          placeholder: "请再次输入新密码",
          modelValue: formData.TwoPassword
        }),
        k: common_vendor.p({
          label: "确认密码",
          required: true,
          name: "TwoPassword"
        }),
        l: common_vendor.sr(editModalForm, "76190189-2,76190189-1", {
          "k": "editModalForm"
        }),
        m: common_vendor.p({
          model: formData,
          rules,
          ["label-width"]: "100",
          ["label-position"]: "top"
        }),
        n: common_vendor.o(createOrEdit, "bb"),
        o: common_vendor.p({
          title: "修改密码"
        })
      };
    };
  }
};
const MiniProgramPage = /* @__PURE__ */ common_vendor._export_sfc(_sfc_main, [["__scopeId", "data-v-76190189"]]);
wx.createPage(MiniProgramPage);
//# sourceMappingURL=../../../.sourcemap/mp-weixin/pages/Front/PasswordEdit.js.map
