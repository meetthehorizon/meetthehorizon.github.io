<script lang="ts">
  import HeroProfile from "$lib/components/HeroProfile.svelte";
  import CPStats from "$lib/components/CPStats.svelte";
  import GithubProjects from "$lib/components/GithubProjects.svelte";
  import CareerTimeline from "$lib/components/CareerTimeline.svelte";
  import MonkeyTypeStats from "$lib/components/MonkeyTypeStats.svelte";
  import ChessRatings from "$lib/components/ChessRatings.svelte";
  import SteamGames from "$lib/components/SteamGames.svelte";
  import Languages from "$lib/components/Languages.svelte";
  import Setup from "$lib/components/Setup.svelte";
  import Music from "$lib/components/Music.svelte";
  import Anime from "$lib/components/Anime.svelte";
  import Books from "$lib/components/Books.svelte";

  let tab = $state("dev");
</script>

<div class="flex min-h-screen">
  <aside class="shrink-0 sticky top-0 p-8">
    <CareerTimeline />
  </aside>

  <main class="flex-1 p-8">
    <div class="flex gap-2 mb-8">
      <button
        class="px-4 py-2 rounded-md text-sm font-medium transition-colors {tab === 'dev' ? 'bg-primary text-primary-foreground' : 'text-muted-foreground hover:text-foreground'}"
        onclick={() => tab = "dev"}
      >
        Dev
      </button>
      <button
        class="px-4 py-2 rounded-md text-sm font-medium transition-colors {tab === 'interests' ? 'bg-primary text-primary-foreground' : 'text-muted-foreground hover:text-foreground'}"
        onclick={() => tab = "interests"}
      >
        Interests
      </button>
    </div>

    {#if tab === "dev"}
      <div class="columns-1 lg:columns-3 gap-8 space-y-8">
        <div class="break-inside-avoid"><HeroProfile /></div>
        <div class="break-inside-avoid"><CPStats /></div>
        <div class="break-inside-avoid"><GithubProjects /></div>
        <div class="break-inside-avoid"><MonkeyTypeStats /></div>
        <div class="break-inside-avoid"><ChessRatings /></div>
        <div class="break-inside-avoid"><Languages /></div>
        <div class="break-inside-avoid"><Setup /></div>
      </div>
    {:else}
      <div class="columns-1 lg:columns-3 gap-8 space-y-8">
        <div class="break-inside-avoid"><HeroProfile /></div>
        <div class="break-inside-avoid"><SteamGames /></div>
        <div class="break-inside-avoid"><Music /></div>
        <div class="break-inside-avoid"><Anime /></div>
        <div class="break-inside-avoid"><Books /></div>
      </div>
    {/if}
  </main>
</div>
