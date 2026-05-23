<script lang="ts">
  let answer = $state("")
  let diceResult = $state("")
  let coinResult = $state("")
  let textInput = $state("")
  let wordCount = $state(0)

  const magic8 = [
    "Yes.", "No.", "Ask again later.", "Definitely.", "Very doubtful.",
    "Signs point to yes.", "Cannot predict now.", "Outlook good.",
    "Don't count on it.", "My sources say no.", "It is certain.",
    "Reply hazy, try again.", "Without a doubt.", "Concentrate and ask again."
  ]

  const shake = () => {
    answer = magic8[Math.floor(Math.random() * magic8.length)]
  }

  const dice = (sides: number) => {
    diceResult = `d${sides}: ${Math.floor(Math.random() * sides) + 1}`
  }

  const flipCoin = () => {
    coinResult = Math.random() > 0.5 ? "HEADS" : "TAILS"
  }

  const countWords = () => {
    wordCount = textInput.trim() ? textInput.trim().split(/\s+/).length : 0
  }

  // Persist to localStorage
  $effect(() => { if (typeof localStorage !== 'undefined') localStorage.setItem("scratchpad-text", textInput) })

  const loaded = typeof window !== 'undefined'
</script>

<div section-scratchpad>
  <div mb="6" text="center">
    <span text="xs" font="mono" tracking="wide" uppercase class="opacity-50">Utilities</span>
    <h2 text="2xl" font="bold" mt="1" mb="0">Scratchpad</h2>
    <p text="sm" class="opacity-50" mt="1">Quick tools, generators, and counters. Nothing saved server-side.</p>
  </div>

  <div flex="~ col lg:row" gap="4" mb="4">
    <!-- Magic 8 Ball -->
    <div class="w-full lg:w-1/3" border="~ black" rounded="0" p="4" text="center">
      <h3 text="lg" font="bold" mb="3">🎱 Magic 8-Ball</h3>
      <div bg="black" text="white" p="6" mb="3" rounded="0" min-h="80px" flex="~" items="center" justify="center">
        <span text="body" font="bold">{answer || "Ask a question..."}</span>
      </div>
      <button border="~ black" rounded="0" bg="transparent" p="2" text="sm" font="mono" class="cursor-pointer w-full hover:bg-black hover:text-white" onclick={shake}>
        SHAKE
      </button>
    </div>

    <!-- Dice Roll -->
    <div class="w-full lg:w-1/3" border="~ black" rounded="0" p="4" text="center">
      <h3 text="lg" font="bold" mb="3">🎲 Dice Roll</h3>
      <div bg="black" text="white" p="4" mb="3" rounded="0" min-h="60px" flex="~" items="center" justify="center">
          <span text="body" font="mono" class="font-bold">{diceResult || "Roll a die"}</span>
      </div>
      <div flex="~ wrap" gap="1">
        {#each [4, 6, 8, 10, 12, 20] as sides}
          <button border="~ black" rounded="0" bg="transparent" p="1" text="xs" font="mono" class="cursor-pointer hover:bg-black hover:text-white" onclick={() => dice(sides)}>
            d{sides}
          </button>
        {/each}
      </div>
    </div>

    <!-- Coin Flip -->
    <div class="w-full lg:w-1/3" border="~ black" rounded="0" p="4" text="center">
      <h3 text="lg" font="bold" mb="3">🪙 Coin Flip</h3>
      <div bg="black" text="white" p="6" mb="3" rounded="0" min-h="80px" flex="~" items="center" justify="center">
        <span text="2xl" font="bold">{coinResult || "🪙"}</span>
      </div>
      <button border="~ black" rounded="0" bg="transparent" p="2" text="sm" font="mono" class="cursor-pointer w-full hover:bg-black hover:text-white" onclick={flipCoin}>
        FLIP
      </button>
    </div>
  </div>

  <!-- Word Counter -->
  <div border="~ black" rounded="0" p="4">
    <h3 text="lg" font="bold" mb="3">📝 Word Counter</h3>
    <textarea
      bind:value={textInput}
      oninput={countWords}
      border="~ black" rounded="0" bg="white" p="3" font="mono" text="sm"
      class="w-full h-32 resize-y outline-none"
      placeholder="Paste or type text here..."
    ></textarea>
    <div flex="~" gap="4" mt="2">
      <span text="xs" font="mono">Words: <span font="bold">{wordCount}</span></span>
      <span text="xs" font="mono">Chars: <span font="bold">{textInput.length}</span></span>
      <span text="xs" font="mono">Lines: <span font="bold">{textInput ? textInput.split("\n").length : 0}</span></span>
    </div>
  </div>
</div>
