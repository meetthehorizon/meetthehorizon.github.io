<script lang="ts">
  import { Tv } from "@lucide/svelte";
  import MediaDisplay from "$lib/components/MediaDisplay.svelte";

  import spiritCircleImg from "$lib/assets/spirit-circle.jpg";
  import fmabImg from "$lib/assets/FMAB.webp";
  import narutoImg from "$lib/assets/naruto.jpg";
  import monsterImg from "$lib/assets/monster.jpg";
  import reZeroImg from "$lib/assets/re-zero.webp";
  import horimiyaImg from "$lib/assets/horimiya.jpg";

  const items = [
    { title: "Spirit Circle", subtitle: "Satoshi Muzukami", img: spiritCircleImg },
    { title: "FMAB", subtitle: "Hiromu Arakawa", img: fmabImg },
    { title: "Naruto", subtitle: "Masashi Kishimoto, Hiroki Adachi", img: narutoImg },
    { title: "Monster", subtitle: "Naoki Urasawa", img: monsterImg },
    { title: "Re:Zero", subtitle: "Tappei Nagatsuki", img: reZeroImg },
    { title: "Horimiya", subtitle: "Dokkai Ahen", img: horimiyaImg },
  ];
</script>

<MediaDisplay icon={Tv} title="Anime" description="Favorites" {items} />
