# Design preview: NEL and Damian McCarthy homepages

Client review demo prepared by Design Ally Ltd. **Revision 1** (9 December 2026), made after the client's feedback on the first test sites.

| Folder | Site | Test link |
| --- | --- | --- |
| `nel/` | Nationwide Employment Lawyers homepage | https://neldemo.web-testlink.com |
| `damian/` | Damian McCarthy homepage (personal site) | https://damian.web-testlink.com |

Each folder is a self-contained static site: `index.html` plus an `img/` folder. No build step and no dependencies. Fonts load from Google Fonts. The enquiry and callback forms run in the browser only and send nothing.

## Before you deploy: checklist

- [ ] **The file layout has changed.** The old root `index.html` and `damian.html` are gone. Deploy the **contents** of `nel/` to the neldemo test link, and the **contents** of `damian/` to the damian test link, so each `index.html` sits at the root of its subdomain with its `img/` folder beside it.
- [ ] **Upload the `img/` folders.** Both pages now use real photos (`nel/img/nel-team.jpg`, `damian/img/damian-portrait.jpg`). Without them the hero shows an empty frame.
- [ ] **Keep both pages out of Google.** Each `index.html` already has `<meta name="robots" content="noindex, nofollow">` in its `<head>`. Do not remove it. If you can, password-protect the test folders as well.
- [ ] **Clear any cache** on the test server (and Cloudflare, if used) so the client sees the new version, not the old dark design.
- [ ] **Check both links on a phone** after deploying: the menu button, a dropdown, the enquiry form and the callback booking.

## Deploying to the test links

1. Delete the old files from both test folders.
2. Upload everything inside `nel/` to the neldemo folder.
3. Upload everything inside `damian/` to the damian folder.
4. Open both links in a private browser window and run through the checklist above.
5. Tell Ahmed when it's live, so the client can be messaged.

## What changed in Revision 1

Both sites:
- New light palette shared by both sites: white and pale blue backgrounds, deep navy text, one blue accent, navy footer. The old dark hero, moving ribbons, marquee and rotating text are removed.
- Dropdown menus (desktop) and tap-to-open sections in the mobile menu.
- Real photos in the hero (see notes below).
- Employment Tribunal time limits updated to six months for problems on or after 1 October 2026 (three months for earlier ones). The enquiry forms flag urgent cases on the same basis.
- Proper page titles, meta descriptions and noindex.

NEL homepage:
- Calmer layout with fewer sections: claims, sectors, "Most firms advise, then hand you to a barrister", experience, how it works, fees, latest articles, time limits, contact.

Damian homepage:
- New portrait-led hero, followed immediately by "What a Senior Advocate does" (the client asked for this explanation at the start).
- The callback booking marks enquiries under £100k without legal expenses insurance as "Refer to NEL", matching the client's two-tier setup.

## Notes for the dev team

- **Homepages only.** Every link to an inner page (menu items, footer links, article cards) is deliberately a dead `#` link: it looks and behaves like a link but keeps the visitor on the homepage. Inner pages are built after the homepages are approved. Do not point any link at the client's current websites.
- **Photos are temporary and low resolution.** Damian's portrait was cut out of a small banner and the team photo is 607px wide in the original. They are fine for review, but they will look soft on large screens. The client is arranging new photos; swap them in when they arrive, keeping the same file names.
- **Still placeholder:** fee figures, case outcomes, the case selection, and all regulatory wording. Do not change the FCA statement without written approval from the client.
- The preview bar at the top of each page ("Design preview by Design Ally Ltd") stays on the test links. It comes off at launch.
- The final sites will be built in WordPress, so any effect here must be reproducible there with plain CSS and vanilla JavaScript.
- Do not change anything else in the pages without checking with Ahmed first.
