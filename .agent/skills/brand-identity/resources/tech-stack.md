# Strict Technical Stack & Architecture Rules

When generating code, scaffolding features, or styling components for this brand, you **MUST** strictly adhere to the following technology choices and architectural patterns. Deviations are not permitted without explicit user approval.

---

## 1. Core Stack Definitions

*   **Framework:** React 18+ (Strict Mode Enabled)
*   **Language:** TypeScript (Strict typing required; no `any` types permitted)
*   **Styling Engine:** Tailwind CSS v3+
*   **Component Primitives:** shadcn/ui (Radix UI under the hood)
*   **Iconography:** Lucide React
*   **Form Handling:** React Hook Form + Zod for validation
*   **Data Fetching:** TanStack Query (React Query) or Next.js App Router data fetching (depending on the meta-framework).

---

## 2. Tailwind CSS Implementation Rules

### Styling Paradigm
*   **Utility-First:** Use utility classes directly in JSX/TSX. Do not extract styles to `.css` files unless absolutely necessary for complex global animations.
*   **Semantic Tokens:** Never use raw hex codes or standard Tailwind colors (e.g., `text-red-500`) if a semantic token exists in `design-tokens.json`. 
    *   *Correct:* `bg-destructive text-destructive-foreground`
    *   *Incorrect:* `bg-red-500 text-white`
*   **Class Merging:** Use `clsx` and `tailwind-merge` (typically via a `cn()` utility function) to handle conditional classes and resolve Tailwind conflicts gracefully.

### Responsive & State Design
*   **Mobile-First:** Write base classes for mobile, then use breakpoint prefixes (`sm:`, `md:`, `lg:`) for larger screens.
*   **Dark Mode:** Implement dark mode exclusively using Tailwind's `dark:` variant modifier. Ensure every background and text color has a logical dark mode equivalent.
*   **Interactive States:** Always define `hover:`, `focus:`, and `disabled:` states for interactive elements. Focus rings should use `focus-visible:ring-2 focus-visible:ring-ring`.

---

## 3. Component Architecture & Patterns

### File Structure
*   Use a feature-based or standard atomic folder structure.
*   Component files should be named in PascalCase (e.g., `UserProfile.tsx`).
*   Keep components small and focused on a single responsibility.

### shadcn/ui Usage
*   shadcn/ui components are owned by the codebase (usually in `components/ui/`). Do not treat them as an external npm package.
*   Customize the primitives in `components/ui/` only if the change applies globally to the brand. Otherwise, extend them via `className` props in the consuming component.

### Layout & Spacing
*   Use Flexbox (`flex`) for 1D layouts (alignment, centering) and CSS Grid (`grid`) for 2D layouts.
*   Rely on `gap-` utilities for spacing between child elements rather than applying `margin` to individual children. This ensures consistent rhythm.

---

## 4. Forbidden Practices (Zero Tolerance)

*   ⛔ **NO jQuery:** Do not use jQuery or direct DOM manipulation (`document.getElementById`). Rely entirely on React state and refs.
*   ⛔ **NO Bootstrap or Material UI:** Do not mix component libraries. Stick to shadcn/ui + Tailwind.
*   ⛔ **NO Inline Styles:** Avoid `<div style={{ marginTop: '10px' }}>`. Use Tailwind: `<div className="mt-2.5">`.
*   ⛔ **NO 'any' Types:** TypeScript `any` is forbidden. Use `unknown` if the type is truly dynamic, and narrow it down using type guards.
*   ⛔ **NO Prop Drilling:** If props are passed down more than 2 levels, implement React Context or a state management solution (Zustand).
