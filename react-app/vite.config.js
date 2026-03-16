import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  server: {
    port: 3000,
    proxy: {
      // Spring controller (for save, etc.)
      '/spring': {
        target: 'http://localhost:8080',
        changeOrigin: true,
      },
      // REST API - Sample format (GetCenterRoutingAdminCriteriaRequest_Response.json)
      // Backend: http://localhost:8085/vrepair-admin/api/v1/...
      '/vrepair-admin': {
        target: 'http://localhost:8085',
        changeOrigin: true,
      },
    },
  },
});
