import { Routes, Route, Navigate } from 'react-router-dom';
import { Login } from './components/Login';
import { MainLayout } from './components/MainLayout';
import { CenterRoutingAdmin } from './components/CenterRoutingAdmin';
import { Placeholder } from './components/Placeholder';

function App() {
  return (
    <div className="app">
      <Routes>
        <Route path="/login" element={<Login />} />
        <Route path="/main" element={<MainLayout />}>
          <Route index element={<CenterRoutingAdmin />} />
          <Route path="center-routing-admin" element={<CenterRoutingAdmin />} />
          <Route path="permission-group" element={<Placeholder title="Permission Group Admin" />} />
          <Route path="user-admin" element={<Placeholder title="User Admin" />} />
          <Route path="center-admin" element={<Placeholder title="Center Admin" />} />
          <Route path="code-admin" element={<Placeholder title="Code Admin" />} />
          <Route path="prioritization" element={<Placeholder title="Prioritization Admin" />} />
          <Route path="screening-rules" element={<Placeholder title="Screening Rules Administration" />} />
          <Route path="commitment-arrivals" element={<Placeholder title="Commitment & Arrivals" />} />
          <Route path="fttp-group" element={<Placeholder title="FTTP Group Admin" />} />
          <Route path="escalation-center" element={<Placeholder title="Escalation Center" />} />
          <Route path="escalation-routing" element={<Placeholder title="Escalation Center Routing" />} />
        </Route>
        <Route path="/" element={<Navigate to="/login" replace />} />
        <Route path="*" element={<Navigate to="/login" replace />} />
      </Routes>
    </div>
  );
}

export default App;
