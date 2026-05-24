import { mount } from "svelte"
import App from "./App.svelte"
import "uno.css"
import "katex/dist/katex.min.css"
import "$lib/styles/prose.css"

const app = mount(App, {
  target: document.getElementById("app")!,
})

export default app
