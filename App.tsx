import { Routes, Route, Navigate } from 'react-router-dom';
import { AuthProvider } from './context/AuthContext';
import Layout from './components/layout/Layout';
import Home from './pages/Home';
import ShareExperience from './pages/ShareExperience';
import Explore from './pages/Explore';
import DestinationPage from './pages/Destination';
import ExperienceDetail from './pages/ExperienceDetail';
import Privacy from './pages/Privacy';
import AdminLogin from './pages/admin/Login';
import AdminDashboard from './pages/admin/Dashboard';
import ProtectedRoute from './components/ProtectedRoute';

export default function App() {
  return (
    <AuthProvider>
      <Routes>
        {/* Public routes wrapped in Layout */}
        <Route element={<Layout />}>
          <Route path="/" element={<Home />} />
          <Route path="/share" element={<ShareExperience />} />
          <Route path="/explore" element={<Explore />} />
          <Route path="/destination/:slug" element={<DestinationPage />} />
          <Route path="/experience/:id" element={<ExperienceDetail />} />
          <Route path="/privacy" element={<Privacy />} />
        </Route>

        {/* Admin routes */}
        <Route path="/admin/login" element={<AdminLogin />} />
        <Route
          path="/admin/*"
          element={
            <ProtectedRoute>
              <AdminDashboard />
            </ProtectedRoute>
          }
        />

        {/* Fallback */}
        <Route path="*" element={<Navigate to="/" replace />} />
      </Routes>
    </AuthProvider>
  );
}
