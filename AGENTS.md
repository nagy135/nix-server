# Fleet service map

When Viktor asks to update the fleet service map, refresh [docs/fleet-services.html](docs/fleet-services.html). It is the source for the public page at [html.infiniter.tech/fleet-services](https://html.infiniter.tech/fleet-services).

1. Use the fleet-work skill to identify the devices and reach them. Take a read-only inventory of running services and containers, served static sites, and Home Assistant apps. Use the host configurations to identify services on devices you cannot reach. Follow reverse proxies to the host running the workload.
2. Update the service and device entries in the HTML, including the snapshot date and any offline-device notes. Mark config-only placements as unverified. Keep the map self-contained and use public-safe service and device labels.
3. Open the map and check that searching finds the right devices, including a service deployed on more than one device. Commit and push the update to `master`. Use the html-share skill to replace the public `fleet-services` page with the committed HTML and verify the link.
