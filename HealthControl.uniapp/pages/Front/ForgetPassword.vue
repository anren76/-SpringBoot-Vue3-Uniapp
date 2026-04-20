<template>
    <view class="login-container">
        <!-- 背景装饰 -->
        <view class="bg-decoration">
            <view class="circle circle-1"></view>
            <view class="circle circle-2"></view>
            <view class="circle circle-3"></view>
        </view>

        <!-- Logo区域 -->
        <view class="logo-area">
            <image class="logo animate-float" src="/static/logo.png" mode="aspectFit"></image>
            <text class="welcome-text animate-fade-in">重置密码</text>
            <text class="slogan animate-fade-in-delay">找回您的账户密码</text>
        </view>

        <!-- 重置密码表单区域 -->
        <view class="login-view animate-slide-up">
            <view class="login-card">
                <form class="login-form">
                    <view class="input-group">
                        <text class="icon">👤</text>
                        <input type="text" v-model="formData.UserName" placeholder="请输入您的账号" class="custom-input" />
                        <view class="input-line"></view>
                    </view>

                    <view class="input-group">
                        <text class="icon">📱</text>
                        <input type="text" v-model="formData.PhoneNumber" placeholder="请输入手机号" class="custom-input" />
                        <view class="input-line"></view>
                    </view>

                    <view class="input-group">
                        <text class="icon">🔒</text>
                        <input type="password" v-model="formData.Password" placeholder="请输入您的密码" class="custom-input"
                            password="true" />
                        <view class="input-line"></view>
                    </view>
                    <button class="login-btn" @click="resetPassword">
                        <text class="btn-text">重置密码</text>
                        <view class="btn-wave"></view>
                    </button>

                    <view class="quick-actions">
                        <text class="register-link" @click="toLogin">返回登录</text>
                    </view>
                </form>
            </view>
        </view>
    </view>
</template>

<script setup>
import { Post } from "@/utils/http";
import { ref } from 'vue';


// 响应式数据
const formData = ref({
    UserName: "",
    Password: "",
    PhoneNumber: "",
});

// 重置密码方法
const resetPassword = async () => {
    if (!formData.value.UserName) {
        uni.showToast({
            title: "请输入账户",
            icon: "none"
        })
        return;
    }

    if (!formData.value.PhoneNumber) {
        uni.showToast({
            title: "请输入手机号",
            icon: "none"
        })
        return;
    }

    if (!formData.value.Password) {
        uni.showToast({
            title: "请输入密码",
            icon: "none"
        })
        return;
    }

    const { Data, Success } = await Post("/User/ForgetPassword", formData.value);
    if (Success) {
        uni.showToast({
            title: "密码重置成功",
            icon: "success"
        });
        uni.redirectTo({
            url: "/pages/Front/Login"
        });
    }
};

// 去登录
const toLogin = () => {
    uni.redirectTo({
        url: "/pages/Front/Login"
    });
};
</script>

<style>
page {
    background-color: white;
}

.login-container {
    min-height: 100vh;
    background: linear-gradient(135deg, #f0f4ff 0%, #ffffff 100%);
    position: relative;
    overflow: hidden;
}

/* 背景装饰 */
.bg-decoration {
    position: absolute;
    width: 100%;
    height: 100%;
    pointer-events: none;
}

.circle {
    position: absolute;
    border-radius: 50%;
    opacity: 0.1;
}

.circle-1 {
    width: 600rpx;
    height: 600rpx;
    background: linear-gradient(45deg, #2CC4F5, #2b85e4);
    top: -200rpx;
    right: -200rpx;
    animation: float 8s ease-in-out infinite;
}

.circle-2 {
    width: 400rpx;
    height: 400rpx;
    background: linear-gradient(45deg, #2b85e4, #2CC4F5);
    bottom: -150rpx;
    left: -150rpx;
    animation: float 12s ease-in-out infinite;
}

.circle-3 {
    width: 300rpx;
    height: 300rpx;
    background: linear-gradient(45deg, #2CC4F5, #2b85e4);
    top: 40%;
    left: 60%;
    animation: float 10s ease-in-out infinite;
}

/* Logo 区域 */
.logo-area {
    padding: 100rpx 0;
    text-align: center;
}

.logo {
    width: 200rpx;
    height: 200rpx;
    margin-bottom: 30rpx;
    filter: drop-shadow(0 8rpx 16rpx rgba(0, 0, 0, 0.1));
}

.welcome-text {
    font-size: 40rpx;
    color: #333;
    font-weight: bold;
    margin-bottom: 16rpx;
    display: block;
}

.slogan {
    font-size: 28rpx;
    color: #666;
    opacity: 0.8;
    display: block;
}

/* 登录视图 */
.login-view {
    width: 100%;
    position: relative;
    margin-top: -120upx;
    background-color: #ffffff;
    border-radius: 8% 8% 0% 0;
}

.login-card {
    padding: 60rpx 40rpx;
    margin: 40rpx 30rpx 0rpx;
}

/* 输入框组 */
.input-group {
    margin-bottom: 50rpx;
    position: relative;
    display: flex;
    align-items: center;
    padding: 0 20rpx;
}

.icon {
    font-size: 36rpx;
    color: #999;
    margin-right: 20rpx;
}

.custom-input {
    flex: 1;
    height: 90rpx;
    font-size: 32rpx;
    background: transparent;
}

.input-line {
    position: absolute;
    bottom: -10rpx;
    left: 0;
    right: 0;
    height: 2rpx;
    background: linear-gradient(90deg, transparent, #e0e0e0, transparent);
    transition: all 0.3s;
}

.custom-input:focus+.input-line {
    height: 3rpx;
    background: linear-gradient(90deg, transparent, #2CC4F5, transparent);
}

/* 按钮样式 */
.login-btn {
    position: relative;
    width: 100%;
    height: 90rpx;
    background: linear-gradient(135deg, #2CC4F5, #2b85e4);
    border: none;
    border-radius: 45rpx;
    margin: 60rpx 0 30rpx;
    padding: 0;
    overflow: hidden;
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 15rpx 30rpx rgba(44, 196, 245, 0.3);
    transition: transform 0.3s ease;
}

.btn-text {
    color: #ffffff;
    font-size: 32rpx;
    font-weight: 600;
    letter-spacing: 4rpx;
    z-index: 1;
}

.btn-wave {
    position: absolute;
    top: 0;
    left: -100%;
    width: 200%;
    height: 100%;
    background: linear-gradient(90deg,
            transparent,
            rgba(255, 255, 255, 0.3),
            transparent);
    transform: skewX(-15deg);
    animation: wave 2s infinite;
}

/* 快捷操作区 */
.quick-actions {
    display: flex;
    justify-content: center;
    margin-top: 30rpx;
    padding: 0 20rpx;
}

.register-link {
    font-size: 28rpx;
    color: #2CC4F5;
}

/* 动画 */
@keyframes float {

    0%,
    100% {
        transform: translateY(0) rotate(0deg);
    }

    50% {
        transform: translateY(-20rpx) rotate(5deg);
    }
}

@keyframes wave {
    0% {
        left: -100%;
    }

    50%,
    100% {
        left: 100%;
    }
}

.animate-float {
    animation: float 3s ease-in-out infinite;
}

.animate-fade-in {
    animation: fadeIn 0.8s ease-out;
}

.animate-fade-in-delay {
    animation: fadeIn 0.8s ease-out 0.3s backwards;
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(20rpx);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.login-btn:active {
    transform: scale(0.98);
    box-shadow: 0 8rpx 15rpx rgba(44, 196, 245, 0.2);
}
</style>