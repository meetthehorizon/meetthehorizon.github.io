<script lang="ts">
  import { ChefHat, ChessKnight, ExternalLink, Trophy } from "@lucide/svelte";
  import { Badge } from "$lib/components/ui/badge";
  import {
    Card,
    CardHeader,
    CardTitle,
    CardDescription,
    CardContent,
  } from "$lib/components/ui/card";

  import codeforcesSvg from "$lib/assets/codeforces.svg";
  import leetcodePng from "$lib/assets/leetcode.png";

  const platforms = [
    {
      name: "Codeforces",
      icon: codeforcesSvg,
      iconType: "image" as const,
      handle: "conart",
      url: "https://codeforces.com/profile/conart",
      rating: 1986,
      rank: "Candidate Master",
      rankClass: "bg-purple-500/10 text-purple-400",
    },
    {
      name: "CodeChef",
      icon: ChefHat,
      iconType: "component" as const,
      handle: "conart",
      url: "https://www.codechef.com/users/conart",
      rating: 1986,
      rank: "5 Star",
      rankClass: "bg-amber-500/10 text-amber-400",
    },
    {
      name: "AtCoder",
      icon: ChessKnight,
      iconType: "component" as const,
      handle: "conart",
      url: "https://atcoder.jp/users/conart",
      rating: 985,
      rank: "6 Kyu",
      rankClass: "bg-green-500/10 text-green-400",
    },
    {
      name: "LeetCode",
      icon: leetcodePng,
      iconType: "image" as const,
      handle: "meet-conart",
      url: "https://leetcode.com/u/meet-conart",
      rating: 1900,
      rank: "Knight",
      rankClass: "bg-blue-500/10 text-blue-400",
    },
  ];
</script>

<Card class="text-center">
  <CardHeader>
    <div class="flex items-center justify-center gap-2">
      <Trophy size={20} class="text-muted-foreground" />
      <CardTitle class="text-xl font-semibold">Competitive Programming</CardTitle>
    </div>
    <CardDescription>Stats across platforms</CardDescription>
  </CardHeader>
  <CardContent>
    <div class="grid gap-4" style="grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));">
      {#each platforms as platform}
        <Card class="hover:scale-[1.02] transition-transform duration-200">
          <CardContent class="flex flex-col gap-3">
            <div class="flex items-center gap-2">
              {#if platform.iconType === "image"}
                <img
                  src={platform.icon}
                  alt={platform.name}
                  class="size-5 shrink-0 brightness-0 invert"
                />
              {:else}
                <platform.icon size={20} />
              {/if}
              <span class="font-semibold">{platform.name}</span>
              <a
                href={platform.url}
                target="_blank"
                rel="noopener noreferrer"
                class="ml-auto inline-flex items-center gap-1 hover:text-foreground transition-colors"
              >
                <span class="text-xs">{platform.handle}</span>
                <ExternalLink size={12} />
              </a>
            </div>

            <div class="flex items-baseline gap-2">
              <span class="text-2xl font-bold">{platform.rating}</span>
              <Badge class={platform.rankClass}>{platform.rank}</Badge>
            </div>
          </CardContent>
        </Card>
      {/each}
    </div>
  </CardContent>
</Card>
