<script lang="ts">
  import { Music } from "@lucide/svelte";
  import MediaDisplay from "$lib/components/MediaDisplay.svelte";

  import irokosuiImg from "$lib/assets/irokosui.jpg";
  import kachaudiImg from "$lib/assets/kachaudi-gali.webp";
  import undertaleOstImg from "$lib/assets/undertale-ost.svg";
  import sorrowsImg from "$lib/assets/sorrows-of-separation.jpg";
  import lofiGirlImg from "$lib/assets/lofi-girl.webp";
  import deathBedImg from "$lib/assets/death-bed-powf.png";

  const items = [
    { title: "Irokosui", subtitle: "Yoh Kamiyama", img: irokosuiImg, url: "https://open.spotify.com/track/62TTN7E1PujMl0hZQ5W6sb" },
    { title: "Kachaudi Gali", subtitle: "Coke Studio", img: kachaudiImg, url: "https://open.spotify.com/track/5eaM2BtVi2SsjA8Q31QGF3" },
    { title: "Undertale OST", subtitle: "Toby Fox", img: undertaleOstImg, url: "https://open.spotify.com/playlist/4K2Wv0RdYLfQzxkYwaUeIn" },
    { title: "Sorrows of Separation", subtitle: "Gamak", img: sorrowsImg, url: "https://open.spotify.com/track/4H31XrUeaY5JGszRdiBTaT" },
    { title: "Lofi Girl", subtitle: "Dimitri Somoguy", img: lofiGirlImg, url: "https://www.youtube.com/watch?v=X4VbdwhkE10" },
    { title: "Death Bed", subtitle: "Powfu", img: deathBedImg, url: "https://open.spotify.com/track/7eJMfftS33KTjuF7lTsMCx" },
  ];
</script>

<MediaDisplay icon={Music} title="Music" description="On repeat" {items} />
