"use client";
import * as React from "react";

// ── Tailwind helpers ──────────────────────────────────────────────────────────
function cn(...classes: (string | false | undefined | null)[]) {
  return classes.filter(Boolean).join(" ");
}

// ── Types ─────────────────────────────────────────────────────────────────────
interface Tab {
  id: string;
  label: string;
}

interface GlobalHeaderProps {
  /** App / module title shown after the brand */
  title?: string;
  /** Tab definitions */
  tabs?: Tab[];
  /** Currently active tab id */
  activeTab?: string;
  /** Called when a tab is clicked */
  onTabChange?: (tabId: string) => void;
  /** Called when the hamburger menu is clicked */
  onMenuClick?: () => void;
}

// ── Icons (inline SVG — no extra dependency needed) ───────────────────────────
const MenuIcon = () => (
  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <line x1="3" y1="6"  x2="21" y2="6"  />
    <line x1="3" y1="12" x2="21" y2="12" />
    <line x1="3" y1="18" x2="21" y2="18" />
  </svg>
);

const SearchIcon = () => (
  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <circle cx="11" cy="11" r="8" />
    <line x1="21" y1="21" x2="16.65" y2="16.65" />
  </svg>
);

const BellIcon = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9" />
    <path d="M13.73 21a2 2 0 0 1-3.46 0" />
  </svg>
);

const HeadphonesIcon = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <path d="M3 18v-6a9 9 0 0 1 18 0v6" />
    <path d="M21 19a2 2 0 0 1-2 2h-1a2 2 0 0 1-2-2v-3a2 2 0 0 1 2-2h3z" />
    <path d="M3 19a2 2 0 0 0 2 2h1a2 2 0 0 0 2-2v-3a2 2 0 0 0-2-2H3z" />
  </svg>
);

const UserIcon = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2" />
    <circle cx="12" cy="7" r="4" />
  </svg>
);

const BotIcon = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <rect x="3" y="11" width="18" height="10" rx="2" />
    <circle cx="12" cy="5" r="2" />
    <path d="M12 7v4" />
    <line x1="8"  y1="16" x2="8"  y2="16" strokeLinecap="round" strokeWidth="3" />
    <line x1="16" y1="16" x2="16" y2="16" strokeLinecap="round" strokeWidth="3" />
  </svg>
);

// ── Default tabs (override via props) ─────────────────────────────────────────
const DEFAULT_TABS: Tab[] = [
  { id: "home",    label: "Home" },
  { id: "admin",   label: "Admin" },
  { id: "reports", label: "Reports" },
];

// ── Component ─────────────────────────────────────────────────────────────────
export function GlobalHeader({
  title,
  tabs = DEFAULT_TABS,
  activeTab,
  onTabChange,
  onMenuClick,
}: GlobalHeaderProps) {
  const [search, setSearch] = React.useState("");

  return (
    <header className="flex flex-col flex-shrink-0 bg-white border-b border-[#E2E3E4]">

      {/* ── Row 1: Brand + Search + Actions ── */}
      <div className="flex items-center h-12 px-3 gap-2">

        {/* Hamburger */}
        <button
          onClick={onMenuClick}
          className="w-8 h-8 flex items-center justify-center rounded-full text-[#231F20] hover:bg-[#EDEDEE] transition-colors flex-shrink-0"
          aria-label="Open menu"
        >
          <MenuIcon />
        </button>

        {/* Brand */}
        <div className="flex items-center gap-1 select-none flex-shrink-0">
          <span className="text-base font-bold text-[#231F20] leading-none">canvas</span>
          <span className="text-base font-bold text-[#D52B1E] leading-none">✓</span>
        </div>

        {/* Module title (optional) */}
        {title && (
          <>
            <div className="w-px h-4 bg-[#E2E3E4] mx-1" />
            <span className="text-xs font-semibold text-[#231F20] flex-shrink-0">{title}</span>
          </>
        )}

        {/* Spacer */}
        <div className="flex-1" />

        {/* Search bar */}
        <div className="flex items-center border border-[#E2E3E4] px-3 py-1.5 gap-2 w-60">
          <span className="text-[#9D9FA2] flex-shrink-0">
            <SearchIcon />
          </span>
          <input
            type="text"
            placeholder="Search"
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="flex-1 text-xs text-[#231F20] placeholder:text-[#9D9FA2] outline-none bg-transparent"
          />
        </div>

        {/* Action icons */}
        <div className="flex items-center gap-0.5 ml-1">
          {[
            { icon: <BellIcon />,       label: "Notifications" },
            { icon: <HeadphonesIcon />, label: "Support" },
            { icon: <BotIcon />,        label: "Assistant" },
            { icon: <UserIcon />,       label: "Profile" },
          ].map(({ icon, label }) => (
            <button
              key={label}
              aria-label={label}
              className="w-8 h-8 flex items-center justify-center rounded-full text-[#231F20] hover:bg-[#EDEDEE] transition-colors"
            >
              {icon}
            </button>
          ))}
        </div>
      </div>

      {/* ── Row 2: Tab bar ── */}
      {tabs.length > 0 && (
        <div className="flex h-9 px-2">
          {tabs.map((tab) => {
            const isActive = tab.id === activeTab;
            return (
              <button
                key={tab.id}
                onClick={() => onTabChange?.(tab.id)}
                className={cn(
                  "inline-flex items-center h-full px-4 text-sm border-b-2 transition-colors cursor-pointer select-none bg-transparent",
                  isActive
                    ? "text-[#231F20] font-bold border-[#D52B1E]"
                    : "text-[#9D9FA2] font-normal border-transparent hover:text-[#231F20]"
                )}
              >
                {tab.label}
              </button>
            );
          })}
        </div>
      )}

    </header>
  );
}
