<script lang="ts">
  import { ChessKnight, ExternalLink, Zap, Flame, Gauge, Clock } from "@lucide/svelte";
  import lichessPng from "$lib/assets/lichess.png";
  import chessDotComSvg from "$lib/assets/chess_dot_com.svg";
  import {
    Card,
    CardHeader,
    CardTitle,
    CardDescription,
    CardContent,
  } from "$lib/components/ui/card";

  const tcIcons = {
    Bullet: Zap,
    Blitz: Flame,
    Rapid: Gauge,
    Classical: Clock,
  } as const;

  const platforms = [
    {
      name: "Lichess",
      icon: lichessPng,
      url: "https://lichess.org/@/ArtisticConjurer",
      ratings: [
        { tc: "Bullet", rating: 1673 },
        { tc: "Blitz", rating: 1428 },
        { tc: "Rapid", rating: 1484 },
        { tc: "Classical", rating: 1508 },
      ],
    },
    {
      name: "Chess.com",
      icon: chessDotComSvg,
      url: "https://www.chess.com/member/conhoriart",
      ratings: [
        { tc: "Bullet", rating: 1275 },
        { tc: "Blitz", rating: 1303 },
        { tc: "Rapid", rating: 1017 },
        { tc: "Classical", rating: "?" },
      ],
    },
  ];
</script>

<Card class="text-center">
  <CardHeader>
    <div class="flex items-center justify-center gap-2">
      <ChessKnight size={20} class="text-muted-foreground" />
      <CardTitle class="text-xl font-semibold">Chess</CardTitle>
    </div>
    <CardDescription>Ratings across platforms</CardDescription>
  </CardHeader>
  <CardContent>
    <div class="grid gap-4" style="grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));">
      {#each platforms as platform}
        <Card class="hover:scale-[1.02] transition-transform duration-200">
          <CardContent class="flex flex-col gap-3">
            <div class="flex items-center gap-2">
              <img
                src={platform.icon}
                alt={platform.name}
                class="size-5 shrink-0 brightness-0 invert"
              />
              <a
                href={platform.url}
                target="_blank"
                rel="noopener noreferrer"
                class="inline-flex items-center gap-1 font-semibold hover:underline"
              >{platform.name} <ExternalLink size={12} /></a>
            </div>
            <div class="space-y-2">
              {#each platform.ratings as r}
                {@const TcIcon = tcIcons[r.tc as keyof typeof tcIcons]}
                <div class="flex items-center justify-between">
                  <div class="flex items-center gap-1.5 text-muted-foreground">
                    <TcIcon size={14} />
                    <span class="text-xs">{r.tc}</span>
                  </div>
                  <span class="text-sm font-bold tabular-nums">{r.rating}</span>
                </div>
              {/each}
            </div>
          </CardContent>
        </Card>
      {/each}
    </div>
  </CardContent>
</Card>
