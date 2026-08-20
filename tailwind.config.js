/** @type {import('tailwindcss').Config} */
export default {
  content: [
    './index.html',
    './src/**/*.{js,ts,jsx,tsx}',
  ],
  theme: {
    extend: {
      colors: {
        navy: {
          50: '#f0f4f8',
          100: '#d9e4f0',
          200: '#b3c9e1',
          300: '#8dadd2',
          400: '#6792c3',
          500: '#4177b4',
          600: '#2d5f9a',
          700: '#1e3a5f',
          800: '#162d4a',
          900: '#0e1f35',
        },
        teal: {
          50: '#f0fdfc',
          100: '#ccfbf6',
          200: '#99f6ee',
          300: '#5eede3',
          400: '#2dd4c8',
          500: '#0d9488',
          600: '#0b7a70',
          700: '#0a6058',
          800: '#094640',
          900: '#062e29',
        },
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', 'sans-serif'],
      },
    },
  },
  plugins: [],
}
