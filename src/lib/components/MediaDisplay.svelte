<script lang="ts">
  import type { Component, Snippet } from "svelte";
  import { ExternalLink } from "@lucide/svelte";
  import {
    Card,
    CardHeader,
    CardTitle,
    CardDescription,
    CardContent,
  } from "$lib/components/ui/card";

  interface MediaItem {
    img: string;
    title: string;
    subtitle: string;
    url?: string;
  }

  let {
    icon,
    title,
    description,
    items,
    children,
  }: {
    icon: Component<{ size?: number; class?: string }>;
    title: string;
    description: string;
    items: MediaItem[];
    children?: Snippet;
  } = $props();
</script>

<Card class="text-center">
  <CardHeader>
    <div class="flex items-center justify-center gap-2">
      <icon size={20} class="text-muted-foreground"></icon>
      <CardTitle class="text-xl font-semibold">{title}</CardTitle>
    </div>
    <CardDescription>{description}</CardDescription>
    {#if children}
      {@render children()}
    {/if}
  </CardHeader>
  <CardContent>
    <div class="grid gap-4" style="grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));">
      {#each items as item}
        <Card class="hover:scale-[1.02] transition-transform duration-200">
          <CardContent class="flex items-center gap-3">
            {#if item.url}
              <a
                href={item.url}
                target="_blank"
                rel="noopener noreferrer"
                class="shrink-0"
              >
                <img
                  src={item.img}
                  alt={item.title}
                  class="size-12 rounded object-cover"
                />
              </a>
            {:else}
              <img
                src={item.img}
                alt={item.title}
                class="size-12 rounded object-cover shrink-0"
              />
            {/if}
            <div class="text-left flex-1 min-w-0">
              {#if item.url}
                <a
                  href={item.url}
                  target="_blank"
                  rel="noopener noreferrer"
                  class="text-sm font-medium hover:underline inline-flex items-center gap-1"
                >{item.title} <ExternalLink size={12} /></a>
              {:else}
                <p class="text-sm font-medium">{item.title}</p>
              {/if}
              <p class="text-muted-foreground text-xs truncate">{item.subtitle}</p>
            </div>
          </CardContent>
        </Card>
      {/each}
    </div>
  </CardContent>
</Card>
