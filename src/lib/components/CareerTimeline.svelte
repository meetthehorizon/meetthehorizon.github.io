<script lang="ts">
  import { Briefcase, Cuboid, GraduationCap } from "@lucide/svelte";
  import {
    Card,
    CardHeader,
    CardTitle,
    CardDescription,
    CardContent,
  } from "$lib/components/ui/card";

  const timeline = [
    {
      period: "2026 - Present",
      title: "Software Engineer",
      org: "Rubrik",
      description: "OCI, Clusters.",
      icon: Cuboid,
    },
    {
      period: "May - July 2025",
      title: "SDE Intern",
      org: "Rubrik",
      description: "Azure, Cloud, Devops.",
      icon: Cuboid,
    },
    {
      period: "2022 - 2026",
      title: "B.Tech Computer Science",
      org: "IIT (BHU) Varanasi",
      description: "Discovered CP, Linux, Coding.",
      icon: GraduationCap,
    },
    {
      period: "2018 - 2022",
      title: "Sr. Secondary School",
      org: "KVS CRPF, Bijanur",
      description: "PCM with CS. Love for maths start here.",
      icon: GraduationCap,
    },
  ];
</script>

<Card class="text-center">
  <CardHeader>
    <div class="flex items-center justify-center gap-2">
      <Briefcase size={20} class="text-muted-foreground" />
      <CardTitle class="text-xl font-semibold">Career & Education</CardTitle>
    </div>
    <CardDescription>Where I've been</CardDescription>
  </CardHeader>
  <CardContent>
    <div class="relative text-left">
      <div class="absolute left-[7px] top-1 bottom-1 w-px bg-border"></div>

      {#each timeline as item, i}
        <div class="relative flex gap-4 pb-6 last:pb-0">
          <div
            class="relative z-10 mt-1.5 size-[15px] rounded-full bg-primary ring-2 ring-background shrink-0"
          ></div>

          <Card
            class="flex-1 hover:scale-[1.02] transition-transform duration-200"
          >
            <CardContent class="flex flex-col gap-2">
              <div class="flex items-center gap-2 text-muted-foreground">
                <item.icon size={14} />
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
        </div>
      {/each}
    </div>
  </CardContent>
</Card>
