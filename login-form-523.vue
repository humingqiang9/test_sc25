<template>
  <div class="login-container">
    <form @submit.prevent="handleSubmit" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input
          id="email"
          type="email"
          v-model="email"
          required
          placeholder="Введите ваш email"
          class="form-input"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input
          id="password"
          type="password"
          v-model="password"
          required
          placeholder="Введите ваш пароль"
          class="form-input"
        />
      </div>
      
      <div class="form-group checkbox-group">
        <label>
          <input
            type="checkbox"
            v-model="rememberMe"
            class="form-checkbox"
          />
          Запомнить меня
        </label>
      </div>
      
      <button type="submit" class="submit-btn" :disabled="!isValid">
        Войти
      </button>
      
      <div class="form-links">
        <a href="#" @click.prevent="handleForgotPassword">Забыли пароль?</a>
        <a href="#" @click.prevent="handleRegister">Создать аккаунт</a>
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
      rememberMe: false
    }
  },
  computed: {
    isValid() {
      // Email validation: basic format check
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      const isEmailValid = emailRegex.test(this.email)
      
      // Password validation: at least 6 characters
      const isPasswordValid = this.password.length >= 6
      
      return isEmailValid && isPasswordValid
    }
  },
  methods: {
    handleSubmit() {
      // Perform login logic
      console.log('Login attempt with:', {
        email: this.email,
        password: this.password,
        rememberMe: this.rememberMe
      })
      
      // Here you would typically make an API call to authenticate
      // For example: await this.$http.post('/api/login', { email, password })
      
      // Simulate successful login
      alert(`Добро пожаловать, ${this.email}!`)
    },
    handleForgotPassword() {
      // Handle forgot password logic
      console.log('Forgot password clicked')
      alert('Функция восстановления пароля')
    },
    handleRegister() {
      // Handle registration logic
      console.log('Register clicked')
      alert('Функция регистрации')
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
  padding: 20px;
}

.login-form {
  background: white;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.login-form h2 {
  text-align: center;
  margin-bottom: 24px;
  color: #333;
}

.form-group {
  margin-bottom: 16px;
}

.form-group label {
  display: block;
  margin-bottom: 6px;
  font-weight: 500;
  color: #555;
}

.form-input {
  width: 100%;
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

.form-input:focus {
  outline: none;
  border-color: #42b983;
  box-shadow: 0 0 0 2px rgba(66, 185, 131, 0.2);
}

.checkbox-group {
  display: flex;
  align-items: center;
}

.checkbox-group input {
  margin-right: 8px;
}

.submit-btn {
  width: 100%;
  padding: 12px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 16px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.submit-btn:hover:not(:disabled) {
  background-color: #359c6d;
}

.submit-btn:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}

.form-links {
  display: flex;
  justify-content: space-between;
  margin-top: 16px;
}

.form-links a {
  color: #42b983;
  text-decoration: none;
  font-size: 14px;
}

.form-links a:hover {
  text-decoration: underline;
}
</style>