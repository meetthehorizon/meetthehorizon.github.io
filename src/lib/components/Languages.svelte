<script lang="ts">
  import { Code2 } from "@lucide/svelte";
  import {
    SiCplusplus,
    SiCss,
    SiGo,
    SiHaskell,
    SiHtml5,
    SiLua,
    SiJavascript,
    SiNixos,
    SiPython,
    SiSvelte,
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

  const languages = [
    { icon: SiGo, name: "Go", url: "https://go.dev" },
    { icon: SiCplusplus, name: "C++", url: "https://isocpp.org" },
    { icon: SiPython, name: "Python", url: "https://www.python.org" },
    { icon: SiHaskell, name: "Haskell", url: "https://www.haskell.org" },
    { icon: SiLua, name: "Lua", url: "https://www.lua.org" },
    { icon: SiNixos, name: "Nix", url: "https://nixos.org" },
    { icon: SiSvelte, name: "Svelte", url: "https://svelte.dev" },
    { icon: SiHtml5, name: "HTML", url: "https://developer.mozilla.org/en-US/docs/Web/HTML" },
    { icon: SiCss, name: "CSS", url: "https://developer.mozilla.org/en-US/docs/Web/CSS" },
    { icon: SiJavascript, name: "JS", url: "https://developer.mozilla.org/en-US/docs/Web/JavaScript" },
  ];
</script>

<TooltipProvider delayDuration={200}>
  <Card class="text-center">
    <CardHeader>
      <div class="flex items-center justify-center gap-2">
        <Code2 size={20} class="text-muted-foreground" />
        <CardTitle class="text-xl font-semibold">Languages</CardTitle>
      </div>
      <CardDescription>What I write in</CardDescription>
    </CardHeader>
    <CardContent>
      <div class="flex flex-wrap justify-center gap-3">
        {#each languages as lang}
          <Tooltip>
            <TooltipTrigger>
              <a
                href={lang.url}
                target="_blank"
                rel="noopener noreferrer"
                class="text-muted-foreground hover:text-foreground transition-colors"
              >
                <lang.icon size={24} />
              </a>
            </TooltipTrigger>
            <TooltipContent>{lang.name}</TooltipContent>
          </Tooltip>
        {/each}
      </div>
    </CardContent>
  </Card>
</TooltipProvider>
