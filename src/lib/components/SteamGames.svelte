<script lang="ts">
  import { ExternalLink, Gamepad2 } from "@lucide/svelte";
  import { SiSteam } from "@icons-pack/svelte-simple-icons";
  import MediaDisplay from "$lib/components/MediaDisplay.svelte";

  import princeOfPersiaImg from "$lib/assets/prince-of-persia.png";
  import undertaleImg from "$lib/assets/undertale-dog.png";
  import acImg from "$lib/assets/ac.png";
  import terrariaImg from "$lib/assets/terraria.png";
  import hollowKnightImg from "$lib/assets/hollow-knight.jpg";
  import skyrimImg from "$lib/assets/skyrim.jpg";
  import stardewImg from "$lib/assets/stardew-valley.jpg";
  import silksongImg from "$lib/assets/silksong.webp";

  const items = [
    { title: "Prince of Persia", subtitle: "∞ times", img: princeOfPersiaImg, url: "https://store.steampowered.com/bundle/23487/Prince_Of_Persia_Franchise/" },
    { title: "Undertale", subtitle: "5 times", img: undertaleImg, url: "https://store.steampowered.com/app/391540/" },
    { title: "AC", subtitle: "527.65 hrs", img: acImg, url: "https://store.steampowered.com/app/812140/" },
    { title: "Terraria", subtitle: "319.4 hrs", img: terrariaImg, url: "https://store.steampowered.com/app/105600/" },
    { title: "Hollow Knight", subtitle: "158.6 hrs", img: hollowKnightImg, url: "https://store.steampowered.com/app/367520/" },
    { title: "Skyrim", subtitle: "114.6 hrs", img: skyrimImg, url: "https://store.steampowered.com/app/489830/" },
    { title: "Stardew Valley", subtitle: "81 hrs", img: stardewImg, url: "https://store.steampowered.com/app/413150/" },
    { title: "Silksong", subtitle: "80.3 hrs", img: silksongImg, url: "https://store.steampowered.com/app/1030300/Hollow_Knight_Silksong/" },
  ];
</script>

<MediaDisplay icon={Gamepad2} title="Gaming" description="Steam" {items}>
  {#snippet children()}
    <a
      href="https://steamcommunity.com/id/meet-conart"
      target="_blank"
      rel="noopener noreferrer"
      class="inline-flex items-center gap-1 hover:underline text-xs"
    ><SiSteam size={14} /> Profile <ExternalLink size={12} /></a>
  {/snippet}
</MediaDisplay>
