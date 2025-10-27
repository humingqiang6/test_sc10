<template>
  <div class="login-container">
    <form @submit.prevent="handleSubmit" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input
          type="email"
          id="email"
          v-model="email"
          required
          placeholder="Введите ваш email"
          class="form-control"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input
          type="password"
          id="password"
          v-model="password"
          required
          placeholder="Введите ваш пароль"
          class="form-control"
        />
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="!isValid" class="btn-login">
          Войти
        </button>
      </div>
      
      <div class="form-group">
        <p v-if="error" class="error-message">{{ error }}</p>
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      error: ''
    }
  },
  computed: {
    isValid() {
      // Basic validation: email must contain @ and password must be at least 6 characters
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return emailRegex.test(this.email) && this.password.length >= 6
    }
  },
  methods: {
    async handleSubmit() {
      // Reset any previous errors
      this.error = ''
      
      // Perform login validation
      try {
        // Here you would typically make an API call to authenticate the user
        console.log('Attempting login with:', { email: this.email, password: this.password })
        
        // Simulate API call
        await this.simulateLogin()
        
        // On success, you might redirect or emit an event
        console.log('Login successful!')
        this.$emit('login-success', { email: this.email })
      } catch (err) {
        this.error = err.message || 'Ошибка входа. Пожалуйста, проверьте данные.'
      }
    },
    
    // Simulate login API call
    simulateLogin() {
      return new Promise((resolve, reject) => {
        setTimeout(() => {
          // For demo purposes, accept any email with @example.com or password "password"
          if (this.email.endsWith('@example.com') || this.password === 'password') {
            resolve({ success: true })
          } else {
            reject(new Error('Неверный email или пароль'))
          }
        }, 1000)
      })
    }
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
  color: #333;
}

.form-control {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

.form-control:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

.btn-login {
  width: 100%;
  padding: 0.75rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.2s;
}

.btn-login:hover:not(:disabled) {
  background-color: #0056b3;
}

.btn-login:disabled {
  background-color: #6c757d;
  cursor: not-allowed;
}

.error-message {
  color: #dc3545;
  text-align: center;
  margin: 0;
}
</style>