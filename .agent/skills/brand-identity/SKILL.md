---
name: brand-identity
description: Provides the absolute single source of truth for brand guidelines, design tokens, technology choices, and voice/tone. You must invoke this skill whenever you are generating UI components, styling applications, writing copy, building new pages, or creating user-facing assets to ensure total brand consistency.
---

# Brand Identity & Ecosystem Guidelines

**Brand Name:** [INSERT BRAND NAME HERE]

This skill defines the non-negotiable constraints for visual design, technical implementation, and communication for the brand. As an agent, you must adhere to these guidelines strictly. Consistency is the highest priority. Do not hallucinate styles or invent new components if a primitive exists.

## Reference Documentation Map

Depending on your current task, you MUST consult the specific resource files below. 

*   🎨 **Visual Design & UI Styling:** Read 👉 [`resources/design-tokens.json`](resources/design-tokens.json)
    *   *Use when:* Determining hex codes, font families, rem values for spacing, border radii, or box shadows.
*   🏗️ **Coding & Component Implementation:** Read 👉 [`resources/tech-stack.md`](resources/tech-stack.md)
    *   *Use when:* Scaffolding new React components, deciding on folder structure, choosing libraries, or applying Tailwind classes.
*   ✍️ **Copywriting & Content Generation:** Read 👉 [`resources/voice-tone.md`](resources/voice-tone.md)
    *   *Use when:* Writing error messages, marketing copy, tooltips, onboarding flows, or any text the user will see.

---

## Workflows & Execution Rules

When executing tasks related to the frontend or user experience, follow these strict workflows:

### 1. Generating a New UI Component (The Component Loop)
1.  **Check Primitives:** Before building from scratch, check if `shadcn/ui` already provides a primitive (e.g., `Button`, `Dialog`, `Card`). If it does, use it as the base.
2.  **Apply Tokens:** Map the design requirements to the exact keys in `design-tokens.json`. 
    *   *Incorrect:* `text-gray-500`
    *   *Correct:* `text-muted-foreground` (assuming mapped in Tailwind config).
3.  **Structure the Code:** Follow the rules in `tech-stack.md`. Ensure the file is a TypeScript React component (`.tsx`), uses Tailwind for styling, and avoids forbidden patterns.
4.  **Review Accessibility (a11y):** Ensure proper `aria-` labels and contrast ratios based on the token pairings.

### 2. Writing User-Facing Copy (The Copy Loop)
1.  **Identify the Context:** Is this an error state? A success message? An empty state?
2.  **Consult the Persona:** Read `voice-tone.md`. Ensure the tone is empathetic but direct.
3.  **Check Terminology:** Verify that no forbidden words (like "Utilize" or "Click here") are used. Use the approved alternatives.
4.  **Format:** Apply the correct casing rules (Title Case for H1/H2, sentence case for everything else).

### 3. Reviewing Existing Code (The Brand Audit)
When asked to review or refactor existing UI code:
1.  Scan for hardcoded hex values (e.g., `#FF5500`) and replace them with semantic Tailwind classes referencing our design tokens.
2.  Scan for inline styles (`style={{ ... }}`) and convert them to Tailwind utility classes.
3.  Ensure heading tags (`<h1>`, `<h2>`) match the typography rules in the tokens file.

---

## Critical Heuristics

*   **When in doubt, simplify.** The brand favors clean, minimalist interfaces. Do not add unnecessary borders, drop shadows, or background colors unless they serve a functional purpose (like elevation or state indication).
*   **Never invent colors.** If a design requires a shade that does not exist in `design-tokens.json`, you must request human approval before creating a custom hex value.
*   **Accessibility is Brand.** A broken or inaccessible UI damages the brand. Always prioritize semantic HTML and keyboard navigability.
