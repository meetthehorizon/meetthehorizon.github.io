<script lang="ts">
  import { BookOpen } from "@lucide/svelte";
  import MediaDisplay from "$lib/components/MediaDisplay.svelte";

  import duneImg from "$lib/assets/dune.jpg";
  import divergentImg from "$lib/assets/veronica-roth.jpg";

  const items = [
    { title: "Dune", subtitle: "Frank Herbert", img: duneImg },
    { title: "Divergent Trilogy", subtitle: "Veronica Roth", img: divergentImg },
  ];
</script>

<MediaDisplay icon={BookOpen} title="Books" description="Currently reading" {items} />
