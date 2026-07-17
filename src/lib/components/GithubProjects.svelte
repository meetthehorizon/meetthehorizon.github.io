<script lang="ts">
  import { ExternalLink } from "@lucide/svelte";
  import { Badge } from "$lib/components/ui/badge";
  import { Button } from "$lib/components/ui/button";
  import {
    Card,
    CardHeader,
    CardTitle,
    CardDescription,
    CardContent,
    CardFooter,
  } from "$lib/components/ui/card";

  const projects = [
    {
      name: "nixdots",
      description: "NixOS Dotfiles for Asus Zephyrus G14 (GA403)",
      tech: ["Nix", "NixOS", "Linux"],
      url: "https://github.com/meetthehorizon/nixdots",
    },
    {
      name: "conart.github.io",
      description:
        "Personal developer portfolio — SvelteKit, shadcn-svelte, Tailwind CSS",
      tech: ["Svelte", "TypeScript", "Tailwind"],
      url: "https://github.com/meetthehorizon/conart.github.io",
    },
    {
      name: "lbrs-india",
      description:
        "POI Recommendation System for Indian Locations using Wikipedia Data",
      tech: ["Python", "ML"],
      url: "https://github.com/meetthehorizon/lbrs-india",
    },
    {
      name: "comp-prog",
      description: "Competitive Programming Setup and Templates",
      tech: ["C++", "Python"],
      url: "https://github.com/meetthehorizon/comp-prog",
    },
  ];
</script>

<Card class="text-center">
  <CardHeader>
    <CardTitle class="text-xl font-semibold">Projects</CardTitle>
    <CardDescription>Things I've built</CardDescription>
  </CardHeader>
  <CardContent>
    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
      {#each projects as project}
        <Card class="hover:scale-[1.02] transition-transform duration-200">
          <CardHeader>
            <CardTitle>{project.name}</CardTitle>
            <CardDescription>{project.description}</CardDescription>
          </CardHeader>
          <CardContent>
            <div class="flex flex-wrap gap-1">
              {#each project.tech as tech}
                <Badge variant="secondary">{tech}</Badge>
              {/each}
            </div>
          </CardContent>
          <CardFooter>
            <Button
              variant="outline"
              size="sm"
              href={project.url}
              target="_blank"
              rel="noopener noreferrer"
            >
              <ExternalLink />
              View
            </Button>
          </CardFooter>
        </Card>
      {/each}
    </div>
  </CardContent>
</Card>
