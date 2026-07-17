<script lang="ts">
  import { base } from "$app/paths";
  import { SiGithub } from "@icons-pack/svelte-simple-icons";
  import { Briefcase, Mail } from "@lucide/svelte";
  import {
    Avatar,
    AvatarImage,
    AvatarFallback,
  } from "$lib/components/ui/avatar";
  import { Button } from "$lib/components/ui/button";
  import {
    Card,
    CardHeader,
    CardTitle,
    CardDescription,
    CardContent,
    CardFooter,
  } from "$lib/components/ui/card";
  import {
    Tooltip,
    TooltipContent,
    TooltipProvider,
    TooltipTrigger,
  } from "$lib/components/ui/tooltip";
</script>

<TooltipProvider delayDuration={200}>
  <Card
    class="text-center hover:scale-[1.02] transition-transform duration-200"
  >
    <CardHeader>
      <Avatar size="lg" class="mx-auto mb-4 !size-28">
        <AvatarImage src="{base}/me.jpg" alt="Kshitij Sharma" />
        <AvatarFallback>KS</AvatarFallback>
      </Avatar>

      <CardTitle class="text-2xl font-bold">Kshitij Sharma</CardTitle>
      <CardDescription class="text-base"
        >Engineer · Tinkerer · Strategist</CardDescription
      >
    </CardHeader>

    <CardContent>
      <p class="max-w-md mx-auto border border-border rounded-lg p-3">
        I'm a multidisciplinary developer, which is really a fancy way of saying
        I have way too many hobbies and I'm mediocre at most of them. When I'm
        not "accidentally" breaking my NixOS install, I usually playing piano,
        indie games, chess, doodling or watching anime.
      </p>
    </CardContent>

    <CardFooter class="justify-center gap-1">
      <Tooltip>
        <TooltipTrigger>
          <Button
            variant="ghost"
            size="icon"
            href="https://github.com/conart"
            target="_blank"
            rel="noopener noreferrer"
          >
            <SiGithub />
          </Button>
        </TooltipTrigger>
        <TooltipContent>GitHub</TooltipContent>
      </Tooltip>

      <Tooltip>
        <TooltipTrigger>
          <Button
            variant="ghost"
            size="icon"
            href="https://www.linkedin.com/in/kshitij-sharma-horizon"
            target="_blank"
            rel="noopener noreferrer"
          >
            <Briefcase />
          </Button>
        </TooltipTrigger>
        <TooltipContent>LinkedIn</TooltipContent>
      </Tooltip>

      <Tooltip>
        <TooltipTrigger>
          <Button
            variant="ghost"
            size="icon"
            href="mailto:github.film418@passmail.net"
          >
            <Mail />
          </Button>
        </TooltipTrigger>
        <TooltipContent>Email</TooltipContent>
      </Tooltip>
    </CardFooter>
  </Card>
</TooltipProvider>
