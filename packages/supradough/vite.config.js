import { defineConfig } from 'vite';
import { resolve } from 'path';
import bundleAudioWorklet from 'vite-plugin-bundle-audioworklet';

export default defineConfig({
  base: './',
  plugins: [bundleAudioWorklet()],
  build: {
    lib: {
      entry: resolve(__dirname, 'index.mjs'),
      formats: ['es'],
      fileName: (ext) => ({ es: 'index.mjs' })[ext],
    },
    rollupOptions: {
      external: [],
    },
    target: 'esnext',
  },
});
