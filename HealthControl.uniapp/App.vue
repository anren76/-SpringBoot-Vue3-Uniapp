<!-- 删掉 <script setup>！！！ 必须用传统写法 -->
<script>
import { useCommonStore } from "@/store";

// 直接写生命周期，不需要导入！
export default {
  onLaunch() {
    const commonStore = useCommonStore();
    if (commonStore.Token) {
      commonStore.GetInfo();
    }
    console.log("App 启动成功");
  },
  onShow() {
    console.log("App 显示");
  },
  onHide() {
    console.log("App 隐藏");
  }
};
</script>

<style lang="scss">
/* 你之前写的所有全局样式、CSS变量、工具类，全部原封不动放在这里 */
page {
    --primary-color: #2979ff;
    --success-color: #4cd964;
    --warning-color: #f0ad4e;
    --error-color: #dd524d;
    --info-color: #909399;
    --text-color: #333333;
    --text-color-light: #666666;
    --text-color-lighter: #999999;
    --text-color-placeholder: #c0c0c0;
    --text-color-disabled: #d9d9d9;
    --text-color-inverse: #ffffff;
    --bg-color: #ffffff;
    --bg-color-grey: #f8f8f8;
    --bg-color-hover: #f1f1f1;
    --bg-color-mask: rgba(0, 0, 0, 0.4);
    --border-color: #e4e7ed;
    --border-color-light: #ebeef5;
    --border-color-lighter: #f2f6fc;
    --font-size-xs: 20upx;
    --font-size-sm: 24upx;
    --font-size-base: 28upx;
    --font-size-md: 32upx;
    --font-size-lg: 36upx;
    --font-size-xl: 40upx;
    --border-radius-sm: 4upx;
    --border-radius-base: 8upx;
    --border-radius-lg: 16upx;
    --border-radius-circle: 50%;
    --border-radius-pill: 9999upx;
    --spacing-xs: 10upx;
    --spacing-sm: 20upx;
    --spacing-base: 30upx;
    --spacing-md: 40upx;
    --spacing-lg: 50upx;
    --spacing-xl: 60upx;
    --box-shadow-sm: 0 2upx 8upx rgba(0, 0, 0, 0.1);
    --box-shadow-base: 0 4upx 12upx rgba(0, 0, 0, 0.15);
    --box-shadow-lg: 0 8upx 24upx rgba(0, 0, 0, 0.2);
    --transition-base: all 0.3s ease;
    --transition-fast: all 0.2s ease;
    --transition-slow: all 0.4s ease;
    --opacity-medium: 0.7;
    --img-size-sm: 40upx;
    --img-size-base: 60upx;
}
$uni-tabbar-height: 100upx;
$uni-img-size-base: 60upx;
$uni-font-size-base: 28upx;
$uni-font-size-md: 32upx;
view,text,navigator,button,input,textarea,label,form {box-sizing:border-box;margin:0;padding:0;}
.text-ellipsis {overflow:hidden;text-overflow:ellipsis;white-space:nowrap;}
.text-ellipsis-2 {overflow:hidden;text-overflow:ellipsis;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;}
.flex {display:flex;}.flex-row {flex-direction:row;}.flex-column {flex-direction:column;}.flex-wrap {flex-wrap:wrap;}.flex-nowrap {flex-wrap:nowrap;}.flex-1 {flex:1;}
.justify-start {justify-content:flex-start;}.justify-end {justify-content:flex-end;}.justify-center {justify-content:center;}.justify-between {justify-content:space-between;}.justify-around {justify-content:space-around;}
.align-start {align-items:flex-start;}.align-end {align-items:flex-end;}.align-center {align-items:center;}.align-stretch {align-items:stretch;}
.text-left {text-align:left;}.text-center {text-align:center;}.text-right {text-align:right;}
.text-primary {color:var(--success-color);}.text-success {color:var(--success-color);}.text-warning {color:var(--warning-color);}.text-error {color:var(--error-color);}.text-info {color:var(--info-color);}
.bg-primary {background-color:var(--primary-color);}.bg-success {background-color:var(--success-color);}.bg-warning {background-color:var(--warning-color);}.bg-error {background-color:var(--error-color);}.bg-info {background-color:var(--info-color);}.bg-white {background-color:#ffffff;}.bg-transparent {background-color:transparent;}.bg-light {background-color:var(--bg-color-grey);}
/* 剩余的工具类、样式全部保留... */
</style>