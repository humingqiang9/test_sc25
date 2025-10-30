<template>
  <div>
    <h1>Datos Cargados</h1>
    <ul>
      <li v-for="item in items" :key="item.id">{{ item.name }}</li>
    </ul>
    <p v-if="loading">Cargando...</p>
    <p v-if="error">Error: {{ error }}</p>
  </div>
</template>

<script>
export default {
  name: 'RandomComponent',
  data() {
    return {
      items: [],
      loading: true,
      error: null
    }
  },
  created() {
    // Simular la carga de datos cuando se crea el componente
    this.fetchData();
  },
  methods: {
    fetchData() {
      // Simulando una llamada a una API
      setTimeout(() => {
        try {
          // Datos simulados
          this.items = [
            { id: 1, name: 'Elemento 1' },
            { id: 2, name: 'Elemento 2' },
            { id: 3, name: 'Elemento 3' }
          ];
          this.loading = false;
        } catch (err) {
          this.error = err.message;
          this.loading = false;
        }
      }, 1000);
    }
  }
}
</script>

<style scoped>
h1 {
  color: #42b983;
}
</style>