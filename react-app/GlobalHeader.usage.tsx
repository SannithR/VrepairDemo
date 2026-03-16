/**
 * GlobalHeader — Usage Example
 *
 * Drop GlobalHeader.tsx into your components folder, then use it like this.
 * Requires: Tailwind CSS configured in your project.
 */

import * as React from "react";
import { GlobalHeader } from "./GlobalHeader";

// ── Example Nav Drawer (minimal) ─────────────────────────────────────────────
function NavDrawer({
  open,
  onClose,
  currentPage,
  onNavigate,
}: {
  open: boolean;
  onClose: () => void;
  currentPage: string;
  onNavigate: (page: string) => void;
}) {
  const items = [
    { label: "Dashboard",   page: "dashboard" },
    { label: "Admin",        page: "admin" },
    { label: "Reports",      page: "reports" },
    { label: "Settings",     page: "settings" },
  ];

  return (
    <>
      {/* Backdrop */}
      {open && (
        <div
          className="fixed inset-0 bg-black/40 z-40"
          onClick={onClose}
        />
      )}

      {/* Drawer */}
      <div
        className={[
          "fixed inset-y-0 left-0 z-50 w-64 bg-white border-r border-[#E2E3E4]",
          "flex flex-col transform transition-transform duration-200",
          open ? "translate-x-0" : "-translate-x-full",
        ].join(" ")}
      >
        {/* Header */}
        <div className="flex items-center justify-between h-12 px-4 border-b border-[#E2E3E4]">
          <span className="text-sm font-bold text-[#231F20]">Navigation</span>
          <button
            onClick={onClose}
            className="w-8 h-8 flex items-center justify-center rounded-full hover:bg-[#EDEDEE] text-[#231F20]"
            aria-label="Close menu"
          >
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
              <line x1="18" y1="6" x2="6" y2="18" />
              <line x1="6" y1="6" x2="18" y2="18" />
            </svg>
          </button>
        </div>

        {/* Nav items */}
        <nav className="flex-1 py-2 overflow-y-auto">
          {items.map((item) => (
            <button
              key={item.page}
              onClick={() => { onNavigate(item.page); onClose(); }}
              className={[
                "w-full text-left px-4 py-2.5 text-sm transition-colors border-l-2",
                currentPage === item.page
                  ? "bg-[#EDEDEE] text-[#231F20] font-semibold border-[#D52B1E]"
                  : "text-[#231F20] hover:bg-[#EDEDEE] border-transparent",
              ].join(" ")}
            >
              {item.label}
            </button>
          ))}
        </nav>
      </div>
    </>
  );
}

// ── App shell example ────────────────────────────────────────────────────────
export default function App() {
  const [drawerOpen, setDrawerOpen] = React.useState(false);
  const [activePage, setActivePage]  = React.useState("dashboard");
  const [activeTab,  setActiveTab]   = React.useState("home");

  return (
    <div className="min-h-screen bg-white flex flex-col">

      <GlobalHeader
        title="My Application"
        tabs={[
          { id: "home",    label: "Home" },
          { id: "admin",   label: "Admin" },
          { id: "reports", label: "Reports" },
        ]}
        activeTab={activeTab}
        onTabChange={setActiveTab}
        onMenuClick={() => setDrawerOpen(true)}
      />

      <NavDrawer
        open={drawerOpen}
        onClose={() => setDrawerOpen(false)}
        currentPage={activePage}
        onNavigate={setActivePage}
      />

      {/* Page content */}
      <main className="flex-1 px-4 py-6 max-w-screen-xl mx-auto w-full">
        <p className="text-xs text-[#231F20]">
          Active page: <strong>{activePage}</strong> — Active tab: <strong>{activeTab}</strong>
        </p>
      </main>

    </div>
  );
}
