---
title: Clubforce Modernisation
subtitle: Tools that help sports clubs run themselves.
date: 2022-01-08 00:00:00
description: I was the first designer at Clubforce and worked on the new version, focused on improving the experience of thousands of users.
featured_alt: "Two Clubforce admin screens: a dashboard with membership charts, and a theme settings page for picking a club's colours and logo."
featured_image: clubforce02.png
gallery_images:
  - clubforce01.png
---

[Clubforce](https://clubforce.com) is a sports club management platform. They provide memberships, fundraising, communications and promotion tools for clubs, and have been around for over ten years. Built for volunteers, by volunteers.

I joined the company as their first designer, to work on the next generation of the platform: Clubforce Modernisation (or simply "CM"). During my time there, I was involved in everything design: from collaborating with managers on user stories and backlog refinement, to building and presenting prototypes to different stakeholders, to developer hand-off.

## Qualitative user research

The most important Clubforce offer was probably fundraising. It's one of the reasons the company exists: to let people living abroad (the "Irish diaspora") support their local clubs back home.

One way clubs raised funds was by selling lotto tickets. To do that, they had to go through a multi-step process: validating licence details, connecting to a payment provider (Stripe), setting up recurring draws etc. It wasn't super complicated, but let's say things could go wrong.

To make better decisions while building and iterating on those journeys, we ran usability tests. Our customer care team reached out to some folks (Clubforce users) and organised online sessions. We recorded them, and used what we learned to prioritise stories.

Here's what one of those looked like (names were changed to protect their identities):

{% include post-components/gallery.html
  columns = 1
  full_width = true
  images = "/images/projects/clubforce05.png"
  alts = "Usability testing board with four colour-coded stages, Experiments, Facts, Insights and Opportunities, each with sticky notes from a session with a club treasurer."
%}


## A design system?

The first version of the (web) platform had been built by a small group of full-stack engineers, without a dedicated designer. It was in pretty good shape, but two big challenges had to be addressed:

1. it had to scale
2. re-branding: we had to consider how to integrate a new logo, typography and colour scheme

I reached out to the engineers, to try and understand some of the decisions that had been made. We found out the interface was made of equal parts Material Design ([Angular Material](https://material.angular.dev), specifically), [Bootstrap](https://getbootstrap.com) and custom-built components.

{% include post-components/gallery.html
  columns = 1
  full_width = true
  images = "/images/projects/clubforce04.png"
  alts = "Audit of inconsistent buttons from the old interface, above a tidy grid of the new contained, outlined and text buttons in idle, hover and disabled states."
%}

*Inventory of buttons in admin areas. And then the button component (on Figma)*

Following the [Atomic Design](https://atomicdesign.bradfrost.com) principles, a Figma library based on [Material UI](https://mui.com/material-ui/) was the first thing we delivered. It contained documentation and guidelines for every component, from typography and colours to page layouts.

The library was a living document. Any time an element needed to be introduced or existing elements needed to be modified, we did an inventory and considered the general impact. Developers and managers were included in the process, which allowed for a more realistic cycle.

## Tokens for better website customisation

Club websites were an important part of Clubforce Modernisation. They gave clubs an easy way to get closer to their supporters, by posting news & updates, contact details and information, and having a shop front for fundraising and memberships.

Customisation was a big part of this. Clubs wanted their websites to look & feel unique. Colours are one of the most recognisable aspects of a club identity.

We researched the most popular colours for each county in Ireland and used that as a starting point. We offered two options: one primary and one secondary. CSS variables were updated based on the user's choices.

{% include post-components/gallery.html
  columns = 1
  full_width = true
  images = "/images/projects/clubforce03.png"
  alts = "Collage of club websites built on the new system: a news section, an About Us block, and two club lotto pages, one green and one red."
%}

*Exploring different colour combinations. A club from Co. Galway could select maroon and white as primary and secondary colours, whereas a club from Co. Mayo could pick red and green*

## A companion app

I also co-designed the first version of Clubforce's mobile companion app. We took it from research and prototypes all the way to engineering hand-off.

## Progressing the company's UX maturity level

I worked with the Head of Product on an initiative to progress the company's UX maturity level, which was still at an early stage. Our main focus was on increasing awareness and improving processes.

That was an ongoing effort. In practical terms it meant things such as:

- dedicated Slack channels and Confluence spaces for design-focused discussions, which were open to everyone in the company;
- a design blog, with regular status updates on ongoing projects and other long form articles;
- a series of talks and workshops on design concepts and process. Those happened in the office and were open to everyone in the company.

## Looking back

When I joined, the platform had no dedicated designer, and the interface was a mix of Angular Material, Bootstrap and custom parts. When I left, designers and engineers shared a Figma library and a set of design tokens. We finally had the same names for things.
