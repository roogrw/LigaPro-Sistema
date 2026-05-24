/** @type {import('tailwindcss').Config} */
export default {
  darkMode: 'class',
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        // LIGAPRO Brand Colors
        ligapro: {
          navy: '#0A1628',
          'navy-light': '#122040',
          'navy-dark': '#060E1A',
          gold: '#FFD700',
          'gold-dark': '#E6C200',
          'gold-light': '#FFE44D',
          white: '#FFFFFF',
        },
        // Sidebar
        sidebar: {
          bg: '#0A1628',
          hover: '#1A3050',
          active: '#1E3A5F',
          text: '#A8B8CC',
          'text-active': '#FFFFFF',
          border: '#1E3A5F',
        },
        // Content Area
        content: {
          bg: '#F0F4F8',
          card: '#FFFFFF',
          border: '#E2E8F0',
        },
        // Status colors
        success: {
          50: '#F0FDF4',
          500: '#22C55E',
          600: '#16A34A',
        },
        warning: {
          50: '#FEFCE8',
          500: '#EAB308',
          600: '#CA8A04',
        },
        danger: {
          50: '#FFF1F2',
          500: '#EF4444',
          600: '#DC2626',
        },
        info: {
          50: '#EFF6FF',
          500: '#3B82F6',
          600: '#2563EB',
        },
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', 'sans-serif'],
      },
      boxShadow: {
        'card': '0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px 0 rgba(0, 0, 0, 0.06)',
        'card-hover': '0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06)',
        'sidebar': '4px 0 15px rgba(0, 0, 0, 0.2)',
        'header': '0 1px 4px rgba(0, 0, 0, 0.08)',
      },
      animation: {
        'slide-in': 'slideIn 0.2s ease-out',
        'fade-in': 'fadeIn 0.3s ease-out',
        'pulse-slow': 'pulse 3s cubic-bezier(0.4, 0, 0.6, 1) infinite',
      },
      keyframes: {
        slideIn: {
          '0%': { transform: 'translateX(-10px)', opacity: '0' },
          '100%': { transform: 'translateX(0)', opacity: '1' },
        },
        fadeIn: {
          '0%': { opacity: '0' },
          '100%': { opacity: '1' },
        },
      },
    },
  },
  plugins: [],
}
