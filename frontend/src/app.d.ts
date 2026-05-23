/// <reference types="svelte" />
/// <reference types="vite/client" />
/// <reference types="unocss/vite" />

declare module "*.md?raw" {
  const content: string
  export default content
}

declare namespace App {
  // interface Locals {}
  // interface Platform {}
  // interface Session {}
}
