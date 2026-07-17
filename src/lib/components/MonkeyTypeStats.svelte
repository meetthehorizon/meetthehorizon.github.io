<script lang="ts">
  import { Keyboard, Timer, Gauge, Target } from "@lucide/svelte";
  import {
    Card,
    CardHeader,
    CardTitle,
    CardDescription,
    CardContent,
  } from "$lib/components/ui/card";

  const results = [
    { duration: "15s", wpm: 121, acc: 99 },
    { duration: "30s", wpm: 98, acc: 97 },
  ];
</script>

<Card class="text-center">
  <CardHeader>
    <div class="flex items-center justify-center gap-2">
      <Keyboard size={20} class="text-muted-foreground" />
      <CardTitle class="text-xl font-semibold">Typing</CardTitle>
    </div>
    <CardDescription>Monkeytype averages</CardDescription>
  </CardHeader>
  <CardContent>
    <div class="grid gap-4" style="grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));">
      {#each results as result}
        <Card class="hover:scale-[1.02] transition-transform duration-200">
          <CardContent class="flex flex-col gap-3">
            <div class="flex items-center gap-2 text-muted-foreground">
              <Timer size={16} />
              <span class="text-sm font-medium">{result.duration}</span>
            </div>
            <div class="grid grid-cols-2 gap-2">
              <div class="text-left">
                <div class="flex items-center gap-1.5">
                  <Gauge size={14} class="text-muted-foreground" />
                  <span class="text-2xl font-bold tabular-nums">{result.wpm}</span>
                </div>
              </div>
              <div class="text-left">
                <div class="flex items-center gap-1.5">
                  <Target size={14} class="text-muted-foreground" />
                  <span class="text-2xl font-bold tabular-nums">{result.acc}%</span>
                </div>
              </div>
            </div>
          </CardContent>
        </Card>
      {/each}
    </div>
  </CardContent>
</Card>
