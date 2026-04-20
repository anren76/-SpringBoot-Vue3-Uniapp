"use strict";
const common_vendor = require("../common/vendor.js");
function GetFileNameByPath(path) {
  if (!path) {
    return "";
  }
  var pos1 = path.lastIndexOf("/");
  var pos2 = path.lastIndexOf("\\");
  var pos = Math.max(pos1, pos2);
  if (pos < 0) {
    return path;
  } else {
    return path.substring(pos + 1);
  }
}
function GetFileTypeByPath(path) {
  if (!path) {
    return "";
  }
  var pos = path.lastIndexOf(".");
  if (pos < 0) {
    return "";
  } else {
    return path.substring(pos + 1);
  }
}
function ConvertArray(value = "", cutting = ",") {
  if (!value) {
    return [];
  }
  return value.split(cutting);
}
function FullConvertUrlArray(value = "", cutting = ",") {
  var arr = ConvertArray(value, cutting);
  return arr.map((x) => {
    return {
      url: x,
      name: GetFileNameByPath(x),
      type: GetFileTypeByPath(x)
    };
  });
}
function GetLoginCode(count = 1) {
  return new Promise((resolve, reject) => {
    common_vendor.index.__f__("log", "at utils/comm.js:211", "aa");
    common_vendor.index.login({
      provider: "weixin",
      onlyAuthorize: true,
      // 微信登录仅请求授权认证
      success: function(event) {
        common_vendor.index.__f__("log", "at utils/comm.js:216", "得到登录的code", event.code);
        resolve(event.code);
      },
      fail: function(err) {
        common_vendor.index.__f__("log", "at utils/comm.js:220", "获取微信的登录状态code失败", err);
        reject(code);
      }
    });
  });
}
exports.FullConvertUrlArray = FullConvertUrlArray;
exports.GetLoginCode = GetLoginCode;
//# sourceMappingURL=../../.sourcemap/mp-weixin/utils/comm.js.map
