<template>
  <div class="container">
    <h2>Vue自定义聚焦指令示例</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会自动获得焦点" 
      class="input-field"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框没有聚焦指令" 
      class="input-field"
    />
    <br><br>
    <input 
      v-focus:delay="1000" 
      type="text" 
      placeholder="这个输入框会在1秒后获得焦点" 
      class="input-field"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 当被绑定的元素挂载到DOM中时...
      mounted(el, binding) {
        // 聚焦元素
        if (binding.arg === 'delay') {
          // 如果指定了delay参数，则延迟聚焦
          setTimeout(() => {
            el.focus();
          }, binding.value || 0);
        } else {
          // 直接聚焦
          el.focus();
        }
      },
      // 指令的更新钩子（如果需要响应参数变化）
      updated(el, binding) {
        if (binding.arg === 'delay' && binding.value) {
          setTimeout(() => {
            el.focus();
          }, binding.value);
        }
      }
    }
  }
}
</script>

<style scoped>
.container {
  padding: 20px;
  max-width: 500px;
  margin: 0 auto;
}

.input-field {
  width: 100%;
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

.input-field:focus {
  border-color: #42b983;
  outline: none;
}
</style>