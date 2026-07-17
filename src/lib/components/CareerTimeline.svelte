<script lang="ts">
  import { Briefcase, GraduationCap } from "@lucide/svelte";
  import {
    Card,
    CardHeader,
    CardTitle,
    CardDescription,
    CardContent,
  } from "$lib/components/ui/card";
  import ScrollArea from "$lib/components/ui/scroll-area/scroll-area.svelte";

  const timeline = [
    {
      period: "2024 – Present",
      title: "Software Engineer",
      org: "Tech Corp",
      description: "Building internal tools and design systems with Svelte and TypeScript.",
      icon: Briefcase,
    },
    {
      period: "2022 – 2024",
      title: "B.Tech Computer Science",
      org: "University of Delhi",
      description: "Focused on algorithms, competitive programming, and systems.",
      icon: GraduationCap,
    },
    {
      period: "2023",
      title: "SDE Intern",
      org: "StartupXYZ",
      description: "Built backend services in Go and deployed on AWS.",
      icon: Briefcase,
    },
    {
      period: "2020 – 2022",
      title: "High School",
      org: "DPS Bangalore",
      description: "Science stream with Computer Science. Discovered competitive programming.",
      icon: GraduationCap,
    },
  ];
</script>

<Card class="text-center">
  <CardHeader>
    <CardTitle class="text-xl font-semibold">Career & Education</CardTitle>
    <CardDescription>Where I've been</CardDescription>
  </CardHeader>
  <CardContent>
    <ScrollArea orientation="horizontal" class="rounded-md">
      <div class="flex gap-4 pb-4 min-w-max">
        {#each timeline as item}
          <Card class="w-56 shrink-0 text-left">
            <CardContent class="flex flex-col gap-2">
              <div class="flex items-center gap-2 text-muted-foreground">
                <item.icon size={16} />
                <span class="text-xs">{item.period}</span>
              </div>
              <div>
                <span class="font-semibold text-sm">{item.title}</span>
                <p class="text-muted-foreground text-xs">{item.org}</p>
              </div>
              <p class="text-muted-foreground text-xs leading-relaxed">
                {item.description}
              </p>
            </CardContent>
          </Card>
        {/each}
      </div>
    </ScrollArea>
  </CardContent>
</Card>
