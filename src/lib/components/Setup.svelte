<script lang="ts">
  import { Monitor } from "@lucide/svelte";
  import {
    SiFishshell,
    SiHyprland,
    SiNeovim,
    SiNixos,
  } from "@icons-pack/svelte-simple-icons";
  import {
    Card,
    CardHeader,
    CardTitle,
    CardDescription,
    CardContent,
  } from "$lib/components/ui/card";
  import {
    Tooltip,
    TooltipContent,
    TooltipProvider,
    TooltipTrigger,
  } from "$lib/components/ui/tooltip";

  import kittySvg from "$lib/assets/kitty.svg";

  const tools = [
    { icon: SiNixos, iconType: "component" as const, name: "NixOS", url: "https://nixos.org" },
    { icon: SiHyprland, iconType: "component" as const, name: "Hyprland", url: "https://hyprland.org" },
    { icon: kittySvg, iconType: "image" as const, name: "Kitty", url: "https://sw.kovidgoyal.net/kitty" },
    { icon: SiFishshell, iconType: "component" as const, name: "Fish", url: "https://fishshell.com" },
    { icon: SiNeovim, iconType: "component" as const, name: "Neovim", url: "https://neovim.io" },
  ];
</script>

<TooltipProvider delayDuration={200}>
  <Card class="text-center">
    <CardHeader>
      <div class="flex items-center justify-center gap-2">
        <Monitor size={20} class="text-muted-foreground" />
        <CardTitle class="text-xl font-semibold">Setup</CardTitle>
      </div>
      <CardDescription>What I use</CardDescription>
    </CardHeader>
    <CardContent>
      <div class="flex flex-wrap justify-center gap-3">
        {#each tools as tool}
          <Tooltip>
            <TooltipTrigger>
              <a
                href={tool.url}
                target="_blank"
                rel="noopener noreferrer"
                class="text-muted-foreground hover:text-foreground transition-colors"
              >
                {#if tool.iconType === "image"}
                  <img src={tool.icon} alt={tool.name} class="size-6 brightness-0 invert" />
                {:else}
                  <tool.icon size={24} />
                {/if}
              </a>
            </TooltipTrigger>
            <TooltipContent>{tool.name}</TooltipContent>
          </Tooltip>
        {/each}
      </div>
    </CardContent>
  </Card>
</TooltipProvider>
