<script lang="ts">
  import { ExternalLink, FolderGit2 } from "@lucide/svelte";
  import {
    SiCplusplus,
    SiLinux,
    SiNixos,
    SiPython,
    SiSvelte,
    SiTailwindcss,
    SiTypescript,
    SiWikipedia,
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

  const projects = [
    {
      name: "nixdots",
      description: "NixOS Dotfiles",
      tech: [
        { icon: SiNixos, name: "Nix", url: "https://nixos.org" },
        { icon: SiNixos, name: "NixOS", url: "https://nixos.org" },
        { icon: SiLinux, name: "Linux", url: "https://kernel.org" },
      ],
      url: "https://github.com/meetthehorizon/nixdots",
    },
    {
      name: "meetthehorizon.github.io",
      description: "Personal Portfolio",
      tech: [
        { icon: SiSvelte, name: "Svelte", url: "https://svelte.dev" },
        {
          icon: SiTypescript,
          name: "TypeScript",
          url: "https://www.typescriptlang.org",
        },
        {
          icon: SiTailwindcss,
          name: "Tailwind CSS",
          url: "https://tailwindcss.com",
        },
      ],
      url: "https://github.com/meetthehorizon/conart.github.io",
    },
    {
      name: "lbrs-india",
      description: "POI Recommendation",
      tech: [
        { icon: SiPython, name: "Python", url: "https://www.python.org" },
        {
          icon: SiWikipedia,
          name: "Wikidata",
          url: "https://www.wikidata.org/wiki/Wikidata:Main_Page",
        },
      ],
      url: "https://github.com/meetthehorizon/lbrs-india",
    },
    {
      name: "comp-prog",
      description: "CP Setup",
      tech: [
        { icon: SiCplusplus, name: "C++", url: "https://isocpp.org" },
        { icon: SiPython, name: "Python", url: "https://www.python.org" },
      ],
      url: "https://github.com/meetthehorizon/comp-prog",
    },
  ];
</script>

<TooltipProvider delayDuration={200}>
  <Card class="text-center">
    <CardHeader>
      <div class="flex items-center justify-center gap-2">
        <FolderGit2 size={20} class="text-muted-foreground" />
        <CardTitle class="text-xl font-semibold">Projects</CardTitle>
      </div>
      <CardDescription>Things I've built</CardDescription>
    </CardHeader>
    <CardContent>
      <div class="grid gap-4" style="grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));">
        {#each projects as project}
          <Card class="hover:scale-[1.02] transition-transform duration-200">
            <CardHeader>
              <CardTitle>
                <a
                  href={project.url}
                  target="_blank"
                  rel="noopener noreferrer"
                  class="inline-flex items-center gap-1 hover:underline"
                  >{project.name} <ExternalLink size={14} /></a
                >
              </CardTitle>
              <CardDescription>{project.description}</CardDescription>
            </CardHeader>
            <CardContent>
              <div class="flex flex-wrap gap-2">
                {#each project.tech as tech}
                  <Tooltip>
                    <TooltipTrigger>
                      <a
                        href={tech.url}
                        target="_blank"
                        rel="noopener noreferrer"
                        class="text-muted-foreground hover:text-foreground transition-colors"
                      >
                        <tech.icon size={18} />
                      </a>
                    </TooltipTrigger>
                    <TooltipContent>{tech.name}</TooltipContent>
                  </Tooltip>
                {/each}
              </div>
            </CardContent>
          </Card>
        {/each}
      </div>
    </CardContent>
  </Card>
</TooltipProvider>
