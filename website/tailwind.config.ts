import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        olive: {
          dark: "#4B3F72",
          DEFAULT: "#7563A6",
          light: "#9B8BC7",
        },
        cream: {
          DEFAULT: "#F0ECFA",
          dark: "#E4DDF3",
          light: "#F7F4FD",
        },
        ivory: {
          DEFAULT: "#FBF9FF",
          soft: "#FAF8EE",
        },
        gold: {
          DEFAULT: "#B7A5E8",
          light: "#DFC98C",
          dark: "#A38B48",
        },
        sage: {
          DEFAULT: "#C9BCEB",
          light: "#D8CEF0",
          dark: "#8B79B5",
        },
        forest: {
          DEFAULT: "#302744",
          text: "#302744",
          muted: "#51466B",
        },
        border: {
          DEFAULT: "#DED7EE",
          dark: "#C8BEDD",
          light: "#ECE6F6",
        },
      },
      fontFamily: {
        serif: ["Cormorant Garamond", "Playfair Display", "Georgia", "serif"],
        sans: ["Plus Jakarta Sans", "-apple-system", "BlinkMacSystemFont", "Segoe UI", "Roboto", "sans-serif"],
        mono: ["JetBrains Mono", "Fira Code", "Courier New", "monospace"],
      },
      borderRadius: {
        'editorial': '1.25rem',
        'pill': '9999px',
      },
      boxShadow: {
        'editorial': '0 4px 20px -2px rgba(75, 63, 114, 0.08)',
        'card': '0 2px 12px rgba(75, 63, 114, 0.06)',
        'lifted': '0 12px 48px -4px rgba(48, 39, 68, 0.16)',
      },
    },
  },
  plugins: [],
};
export default config;
