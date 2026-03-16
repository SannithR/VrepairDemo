import { useState } from 'react';
import { Outlet, useNavigate, useLocation } from 'react-router-dom';
import { AppHeader } from './AppHeader';

const PAGE_TITLES = {
  '/main/center-routing-admin': 'Center Routing Admin',
  '/main/permission-group':     'Permission Group Admin',
  '/main/user-admin':           'User Admin',
  '/main/center-admin':         'Center Admin',
  '/main/code-admin':           'Code Admin',
  '/main/prioritization':       'Prioritization Admin',
  '/main/screening-rules':      'Screening Rules Administration',
  '/main/commitment-arrivals':  'Commitment & Arrivals',
  '/main/fttp-group':           'FTTP Group Admin',
  '/main/escalation-center':    'Escalation Center',
  '/main/escalation-routing':   'Escalation Center Routing',
};

const NAV_GROUPS = [
  {
    label: 'Admin',
    items: [
      { path: '/main/center-routing-admin', label: 'Center Routing Admin' },
      { path: '/main/permission-group',     label: 'Permission Group Admin' },
      { path: '/main/user-admin',           label: 'User Admin' },
      { path: '/main/center-admin',         label: 'Center Admin' },
      { path: '/main/code-admin',           label: 'Code Admin' },
    ],
  },
  {
    label: 'Screening / WSC',
    items: [
      { path: '/main/prioritization',  label: 'Prioritization Admin' },
      { path: '/main/screening-rules', label: 'Screening Rules Administration' },
    ],
  },
  {
    label: 'Commitments / Group Admin',
    items: [
      { path: '/main/commitment-arrivals', label: 'Commitment & Arrivals' },
      { path: '/main/fttp-group',          label: 'FTTP Group Admin' },
    ],
  },
  {
    label: 'Escalation Admin',
    items: [
      { path: '/main/escalation-center',  label: 'Escalation Center' },
      { path: '/main/escalation-routing', label: 'Escalation Center Routing' },
    ],
  },
];

const CloseIcon = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <line x1="18" y1="6"  x2="6"  y2="18" />
    <line x1="6"  y1="6"  x2="18" y2="18" />
  </svg>
);

export function MainLayout() {
  const [drawerOpen, setDrawerOpen] = useState(false);
  const navigate   = useNavigate();
  const location   = useLocation();

  const pageTitle = PAGE_TITLES[location.pathname];
  const tabs = pageTitle ? [{ id: location.pathname, label: pageTitle }] : [];

  return (
    <div className="main-layout">

      <AppHeader
        tabs={tabs}
        activeTab={location.pathname}
        onMenuClick={() => setDrawerOpen(true)}
      />

      {/* Nav drawer */}
      {drawerOpen && (
        <div className="nav-drawer-backdrop" onClick={() => setDrawerOpen(false)} />
      )}
      <div className="nav-drawer" style={{ transform: drawerOpen ? 'translateX(0)' : 'translateX(-100%)' }}>
        <div className="nav-drawer__header">
          <span className="nav-drawer__title">Navigation</span>
          <button
            type="button"
            className="nav-drawer__close"
            aria-label="Close menu"
            onClick={() => setDrawerOpen(false)}
          >
            <CloseIcon />
          </button>
        </div>
        <nav className="nav-drawer__nav">
          {NAV_GROUPS.map((group) => (
            <div key={group.label}>
              <div className="nav-drawer__group-label">{group.label}</div>
              {group.items.map((item) => (
                <button
                  key={item.path}
                  type="button"
                  className={`nav-drawer__item${location.pathname === item.path ? ' nav-drawer__item--active' : ''}`}
                  onClick={() => { navigate(item.path); setDrawerOpen(false); }}
                >
                  {item.label}
                </button>
              ))}
            </div>
          ))}
        </nav>
      </div>

      <main className="main-content">
        <Outlet />
      </main>

      <footer className="main-status-bar">
        <span>Initialized application successfully</span>
      </footer>

    </div>
  );
}
