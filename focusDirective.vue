<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会在页面加载时自动聚焦" />
    <br><br>
    <input type="text" placeholder="这个输入框没有自动聚焦" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    focus: {
      // 当绑定元素插入到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus()
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 10px;
  margin: 10px;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  border-color: #409eff;
  outline: none;
}
</style>