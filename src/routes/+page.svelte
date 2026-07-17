<script lang="ts">
  import HeroProfile from "$lib/components/HeroProfile.svelte";
  import CPStats from "$lib/components/CPStats.svelte";
  import GithubProjects from "$lib/components/GithubProjects.svelte";
  import CareerTimeline from "$lib/components/CareerTimeline.svelte";
</script>

<div class="max-w-xl mt-8 ml-8 space-y-8">
  <HeroProfile />
  <CPStats />
  <GithubProjects />
  <CareerTimeline />
</div>
