<template>
  <div>
    <h1>Datos Cargados</h1>
    <ul>
      <li v-for="item in datos" :key="item.id">
        {{ item.nombre }}
      </li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'DatosComponente',
  data() {
    return {
      datos: []
    }
  },
  async created() {
    try {
      const respuesta = await fetch('https://jsonplaceholder.typicode.com/users');
      this.datos = await respuesta.json();
    } catch (error) {
      console.error('Error al cargar los datos:', error);
    }
  }
}
</script>

<style scoped>
h1 {
  color: #42b883;
}
</style>