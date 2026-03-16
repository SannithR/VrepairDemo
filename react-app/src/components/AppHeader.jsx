import { useState } from 'react';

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

const BotIcon = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <rect x="3" y="11" width="18" height="10" rx="2" />
    <circle cx="12" cy="5" r="2" />
    <path d="M12 7v4" />
    <line x1="8"  y1="16" x2="8"  y2="16" strokeLinecap="round" strokeWidth="3" />
    <line x1="16" y1="16" x2="16" y2="16" strokeLinecap="round" strokeWidth="3" />
  </svg>
);

const UserIcon = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2" />
    <circle cx="12" cy="7" r="4" />
  </svg>
);

const ACTION_ICONS = [
  { icon: <BellIcon />,       label: 'Notifications' },
  { icon: <HeadphonesIcon />, label: 'Support' },
  { icon: <BotIcon />,        label: 'Assistant' },
  { icon: <UserIcon />,       label: 'Profile' },
];

export function AppHeader({ tabs = [], activeTab, onTabChange, onMenuClick }) {
  const [searchValue, setSearchValue] = useState('');

  return (
    <header className="app-header">

      {/* Row 1 — Brand bar */}
      <div className="app-header__top">

        <button
          type="button"
          className="app-header__icon-btn"
          aria-label="Open menu"
          onClick={onMenuClick}
        >
          <MenuIcon />
        </button>

        <div className="app-header__brand">
          <span className="app-header__brand-name">canvas</span>
          <span className="app-header__brand-mark">✓</span>
        </div>

        <div className="app-header__spacer" />

        <div className="app-header__search">
          <span className="app-header__search-icon">
            <SearchIcon />
          </span>
          <input
            type="text"
            placeholder="Search"
            value={searchValue}
            onChange={(e) => setSearchValue(e.target.value)}
            className="app-header__search-input"
          />
        </div>

        <div className="app-header__actions">
          {ACTION_ICONS.map(({ icon, label }) => (
            <button
              key={label}
              type="button"
              aria-label={label}
              className="app-header__icon-btn"
            >
              {icon}
            </button>
          ))}
        </div>

      </div>

      {/* Row 2 — Tab bar */}
      {tabs.length > 0 && (
        <div className="app-header__tabs">
          {tabs.map((tab) => (
            <button
              key={tab.id}
              type="button"
              className={`app-header__tab${tab.id === activeTab ? ' app-header__tab--active' : ''}`}
              onClick={() => onTabChange?.(tab.id)}
            >
              {tab.label}
            </button>
          ))}
        </div>
      )}

    </header>
  );
}
